import 'dotenv/config';
import express from 'express';
import cors from 'cors';
import http from 'node:http';
import pg from 'pg';
import { Server } from 'socket.io';
import { randomUUID } from 'node:crypto';

const { Pool } = pg;
const app = express();
const server = http.createServer(app);
const io = new Server(server, {
  cors: { origin: process.env.CLIENT_ORIGIN?.split(',') ?? '*', methods: ['GET', 'POST'] }
});
const pool = new Pool({ connectionString: process.env.DATABASE_URL });

app.use(cors({ origin: process.env.CLIENT_ORIGIN?.split(',') ?? '*' }));
app.use(express.json({ limit: '1mb' }));

app.get('/api/health', async (_req, res) => {
  try {
    await pool.query('SELECT 1');
    res.json({ ok: true, service: 'rider-api', database: 'connected' });
  } catch {
    res.status(503).json({ ok: false, service: 'rider-api', database: 'unavailable' });
  }
});

app.post('/api/rides', async (req, res) => {
  const { customerName, pickupText, dropText, vehicleType } = req.body ?? {};
  const allowedVehicles = new Set(['BIKE', 'AUTO', 'CAB']);

  if (![customerName, pickupText, dropText].every(
    value => typeof value === 'string' && value.trim().length > 0
  ) || !allowedVehicles.has(vehicleType)) {
    return res.status(400).json({
      error: 'customerName, pickupText, dropText and a valid vehicleType are required'
    });
  }

  try {
    const id = randomUUID();
    const result = await pool.query(
      `INSERT INTO rides
       (id, customer_name, pickup_text, drop_text, vehicle_type, status)
       VALUES ($1, $2, $3, $4, $5, 'SEARCHING')
       RETURNING id, customer_name, pickup_text, drop_text, vehicle_type, status, created_at`,
      [id, customerName.trim(), pickupText.trim(), dropText.trim(), vehicleType]
    );

    const ride = result.rows[0];
    io.emit('ride:created', ride);
    return res.status(201).json({ ride });
  } catch (error) {
    console.error('Create ride failed:', error.message);
    return res.status(500).json({ error: 'Unable to create ride' });
  }
});

app.get('/api/rides', async (_req, res) => {
  try {
    const result = await pool.query(
      `SELECT id, customer_name, pickup_text, drop_text, vehicle_type, status, created_at
       FROM rides ORDER BY created_at DESC LIMIT 100`
    );
    res.json({ rides: result.rows });
  } catch (error) {
    console.error('List rides failed:', error.message);
    res.status(500).json({ error: 'Unable to fetch rides' });
  }
});

io.on('connection', socket => {
  socket.emit('server:ready', { service: 'RIDER', connected: true });
});

const port = Number(process.env.PORT || 4000);
server.listen(port, () => {
  console.log(`RIDER API listening on port ${port}`);
});
