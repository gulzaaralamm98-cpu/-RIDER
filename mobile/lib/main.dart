import 'package:flutter/material.dart';

void main() => runApp(const RiderApp());

const riderGold = Color(0xFFFFC928);
const riderBlack = Color(0xFF090909);
const riderPanel = Color(0xFF171717);

class RiderApp extends StatelessWidget {
  const RiderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RIDER',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: riderBlack,
        colorScheme: const ColorScheme.dark(
          primary: riderGold,
          secondary: riderGold,
          surface: riderPanel,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: riderBlack,
          foregroundColor: Colors.white,
          centerTitle: false,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: riderPanel,
          hintStyle: const TextStyle(color: Colors.white54),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: riderGold,
            foregroundColor: riderBlack,
            minimumSize: const Size.fromHeight(52),
            textStyle: const TextStyle(fontWeight: FontWeight.w800),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
      ),
      home: const RoleSelectionScreen(),
    );
  }
}

enum RiderRole { customer, captain }

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              Container(
                height: 72,
                width: 72,
                decoration: BoxDecoration(
                  color: riderGold,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Icon(Icons.route_rounded,
                    color: riderBlack, size: 42),
              ),
              const SizedBox(height: 22),
              const Text('RIDER',
                  style: TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 3,
                  )),
              const Text('YOUR RIDE. YOUR WAY.',
                  style: TextStyle(color: riderGold, letterSpacing: 2)),
              const SizedBox(height: 14),
              const Text(
                'Bihar ka smart ride platform.',
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
              const Spacer(),
              _RoleCard(
                icon: Icons.person_pin_circle_outlined,
                title: 'Continue as Customer',
                subtitle: 'Book a bike, auto or cab',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const CustomerHomeScreen(),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              _RoleCard(
                icon: Icons.two_wheeler,
                title: 'Continue as Captain',
                subtitle: 'Go online and receive ride requests',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const CaptainHomeScreen(),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Center(
                child: Text(
                  'DEMO STARTER • Authentication not yet connected',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white38, fontSize: 11),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: riderPanel,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Icon(icon, color: riderGold, size: 34),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(subtitle,
                        style: const TextStyle(
                            color: Colors.white60, fontSize: 12)),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios,
                  color: riderGold, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomerHomeScreen extends StatefulWidget {
  const CustomerHomeScreen({super.key});

  @override
  State<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends State<CustomerHomeScreen> {
  final pickup = TextEditingController(text: 'Current location (demo)');
  final destination = TextEditingController();
  String vehicle = 'BIKE';
  String? status;

  @override
  void dispose() {
    pickup.dispose();
    destination.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RIDER'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const CaptainHomeScreen()),
            ),
            child: const Text('Captain mode',
                style: TextStyle(color: riderGold)),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text('Where are you going?',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          const Text('Book your ride in a few simple steps.',
              style: TextStyle(color: Colors.white60)),
          const SizedBox(height: 22),
          _Field(
            controller: pickup,
            label: 'PICKUP LOCATION',
            icon: Icons.my_location,
          ),
          const SizedBox(height: 12),
          _Field(
            controller: destination,
            label: 'DROP LOCATION',
            icon: Icons.location_on_outlined,
            hint: 'Enter destination',
          ),
          const SizedBox(height: 20),
          const Text('CHOOSE YOUR RIDE',
              style: TextStyle(
                  color: riderGold,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1)),
          const SizedBox(height: 10),
          Row(
            children: [
              _VehicleChoice(
                title: 'Bike',
                icon: Icons.two_wheeler,
                selected: vehicle == 'BIKE',
                onTap: () => setState(() => vehicle = 'BIKE'),
              ),
              const SizedBox(width: 8),
              _VehicleChoice(
                title: 'Auto',
                icon: Icons.electric_rickshaw,
                selected: vehicle == 'AUTO',
                onTap: () => setState(() => vehicle = 'AUTO'),
              ),
              const SizedBox(width: 8),
              _VehicleChoice(
                title: 'Cab',
                icon: Icons.local_taxi,
                selected: vehicle == 'CAB',
                onTap: () => setState(() => vehicle = 'CAB'),
              ),
            ],
          ),
          const SizedBox(height: 22),
          ElevatedButton.icon(
            onPressed: () {
              if (destination.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please enter a destination')),
                );
                return;
              }
              setState(() {
                status = 'DEMO: ${vehicle.toLowerCase()} ride request prepared '
                    'from ${pickup.text} to ${destination.text}. '
                    'No real captain has been contacted.';
              });
            },
            icon: const Icon(Icons.search),
            label: const Text('FIND A RIDE'),
          ),
          if (status != null) ...[
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: riderPanel,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: riderGold),
              ),
              child: Text(status!, style: const TextStyle(height: 1.5)),
            ),
          ],
          const SizedBox(height: 24),
          const _InfoPanel(
            title: 'Ride safety',
            text:
                'Live tracking, verified captains, ride PIN and SOS will be added in the production integration phase.',
          ),
        ],
      ),
    );
  }
}

class CaptainHomeScreen extends StatefulWidget {
  const CaptainHomeScreen({super.key});

  @override
  State<CaptainHomeScreen> createState() => _CaptainHomeScreenState();
}

class _CaptainHomeScreenState extends State<CaptainHomeScreen> {
  bool online = false;
  bool accepted = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RIDER CAPTAIN'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const CustomerHomeScreen()),
            ),
            child: const Text('Customer mode',
                style: TextStyle(color: riderGold)),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text('Captain dashboard',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          const Text('Manage your availability and rides.',
              style: TextStyle(color: Colors.white60)),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: riderPanel,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                Icon(
                  online ? Icons.wifi_tethering : Icons.wifi_off,
                  color: online ? Colors.greenAccent : Colors.white54,
                  size: 32,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(online ? 'You are ONLINE' : 'You are OFFLINE',
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 17)),
                      const Text('Demo availability switch',
                          style:
                              TextStyle(color: Colors.white54, fontSize: 12)),
                    ],
                  ),
                ),
                Switch(
                  value: online,
                  activeColor: riderGold,
                  onChanged: (value) => setState(() {
                    online = value;
                    accepted = false;
                  }),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Row(
            children: [
              Expanded(
                child: _MetricCard(label: 'TODAY EARNINGS', value: '₹0'),
              ),
              SizedBox(width: 10),
              Expanded(
                child: _MetricCard(label: 'COMPLETED RIDES', value: '0'),
              ),
            ],
          ),
          const SizedBox(height: 22),
          const Text('RIDE REQUESTS',
              style: TextStyle(
                  color: riderGold,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1)),
          const SizedBox(height: 10),
          if (!online)
            const _InfoPanel(
              title: 'You are offline',
              text: 'Go online to become eligible for ride requests.',
            )
          else if (!accepted)
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: riderPanel,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: riderGold),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Sample ride request',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
                  const SizedBox(height: 8),
                  const Text('Pickup: Patna Junction (demo)'),
                  const Text('Drop: Gandhi Maidan (demo)'),
                  const Text('Estimated fare: Not calculated'),
                  const SizedBox(height: 14),
                  ElevatedButton(
                    onPressed: () => setState(() => accepted = true),
                    child: const Text('ACCEPT DEMO REQUEST'),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'This is a sample request, not a real customer booking.',
                    style: TextStyle(color: Colors.white38, fontSize: 11),
                  ),
                ],
              ),
            )
          else
            const _InfoPanel(
              title: 'Demo request accepted',
              text:
                  'Real pickup navigation, customer details and ride PIN will be enabled after backend integration.',
            ),
        ],
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({
    required this.controller,
    required this.label,
    required this.icon,
    this.hint,
  });

  final TextEditingController controller;
  final String label;
  final IconData icon;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, color: riderGold),
        labelStyle: const TextStyle(color: riderGold, fontSize: 11),
      ),
    );
  }
}

class _VehicleChoice extends StatelessWidget {
  const _VehicleChoice({
    required this.title,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
          decoration: BoxDecoration(
            color: selected ? riderGold.withOpacity(.14) : riderPanel,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected ? riderGold : Colors.white12,
              width: selected ? 1.5 : 1,
            ),
          ),
          child: Column(
            children: [
              Icon(icon, color: riderGold, size: 27),
              const SizedBox(height: 7),
              Text(title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: selected ? riderGold : Colors.white,
                  )),
            ],
          ),
        ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: riderPanel,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(color: Colors.white54, fontSize: 10)),
          const SizedBox(height: 8),
          Text(value,
              style: const TextStyle(
                  color: riderGold,
                  fontSize: 24,
                  fontWeight: FontWeight.w900)),
        ],
      ),
    );
  }
}

class _InfoPanel extends StatelessWidget {
  const _InfoPanel({required this.title, required this.text});
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: riderPanel,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  color: riderGold, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(text, style: const TextStyle(color: Colors.white70, height: 1.4)),
        ],
      ),
    );
  }
}
