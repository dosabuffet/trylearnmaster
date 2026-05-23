import "./HomePage.css";

export function HomePage() {
  const year = new Date().getFullYear();

  return (
    <main className="page">
      <section className="hero">
        <p className="eyebrow">Coming soon</p>
        <h1>
          Learn smarter.
          <br />
          Master what matters.
        </h1>
        <p className="lead">
          We are building a focused place to practice, track progress, and build
          real skill — without the noise.
        </p>
        <a className="cta" href="mailto:hello@trylearnmaster.com">
          Get in touch
        </a>
      </section>

      <footer className="footer">
        <p>&copy; {year} Try Learn Master</p>
      </footer>
    </main>
  );
}
