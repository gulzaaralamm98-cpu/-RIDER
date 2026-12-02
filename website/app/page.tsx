export default function HomePage() {
  return (
    <main className="shell">
      <nav className="nav">
        <a className="brand" href="/">RIDER<span>.</span></a>
        <div className="navLinks">
          <a href="#services">Services</a>
          <a href="#captain">Become a Captain</a>
          <a className="navButton" href="#book">Book a ride</a>
        </div>
      </nav>

      <section className="hero">
        <div className="heroCopy">
          <p className="eyebrow">BIHAR • SMARTER CITY RIDES</p>
          <h1>Your ride.<br /><em>Your way.</em></h1>
          <p className="intro">
            A simpler way to move around. Choose a bike, auto or cab with RIDER.
          </p>
          <a className="goldButton" href="#book">Explore RIDER <span>→</span></a>
          <p className="note">Booking shown here is a launch placeholder. Live booking will be enabled after backend integration.</p>
        </div>
        <div className="heroCard" id="book">
          <div className="cardTop"><span className="dot" /> RIDER TRIP PLANNER</div>
          <div className="routeLine">
            <div className="pin start" />
            <div><small>PICKUP</small><strong>Choose your location</strong></div>
          </div>
          <div className="routeLine">
            <div className="pin end" />
            <div><small>DROP</small><strong>Where are you going?</strong></div>
          </div>
          <div className="vehicleRow"><span>🏍️ Bike</span><span>🛺 Auto</span><span>🚘 Cab</span></div>
          <button className="wideButton" disabled>BOOKING COMING SOON</button>
          <small className="muted">Connect maps, authentication and ride APIs to activate booking.</small>
        </div>
      </section>

      <section className="services" id="services">
        <p className="eyebrow">MOVE YOUR WAY</p>
        <h2>One platform. More ways to ride.</h2>
        <div className="serviceGrid">
          <article><b>🏍️</b><h3>Bike</h3><p>Quick solo trips across town.</p></article>
          <article><b>🛺</b><h3>Auto</h3><p>A convenient everyday option.</p></article>
          <article><b>🚘</b><h3>Cab</h3><p>Comfort for longer journeys.</p></article>
        </div>
      </section>

      <section className="captain" id="captain">
        <div><p className="eyebrow">DRIVE WITH RIDER</p><h2>Turn your time into opportunity.</h2>
          <p>Captain onboarding, document verification and earnings tools will be available in the RIDER app.</p></div>
        <a className="goldButton" href="mailto:captains@rider.example">Captain enquiries <span>→</span></a>
      </section>
      <footer>© {new Date().getFullYear()} RIDER. Built for Bihar.</footer>
    </main>
  );
}
