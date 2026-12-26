// ShopWave API — the one service the whole DevOps course deploys.
// Keep it small on purpose: the platform is the lesson, not the app.
const express = require('express');
const { Pool } = require('pg');

const app = express();
app.use(express.json());

const config = {
  port: process.env.PORT || 8080,
  db: {
    host: process.env.DB_HOST || 'localhost',
    port: Number(process.env.DB_PORT || 5432),
    user: process.env.DB_USER || 'shopwave',
    password: process.env.DB_PASSWORD || 'shopwave',
    database: process.env.DB_NAME || 'shopwave',
  },
  version: process.env.APP_VERSION || 'dev',
};

const pool = new Pool(config.db);

// --- health endpoints (Module 3 health checks, Module 9 probes) ---
app.get('/health', (req, res) => res.send('ok'));                 // liveness: the process is up
app.get('/ready', async (req, res) => {                           // readiness: can I serve? checks the DB
  try { await pool.query('SELECT 1'); res.send('ready'); }
  catch (err) { res.status(503).send('db unavailable: ' + err.message); }
});

// --- the shop ---
app.get('/api/products', async (req, res, next) => {
  try {
    const { rows } = await pool.query('SELECT id, name, price FROM products ORDER BY id');
    res.json(rows);
  } catch (err) { next(err); }
});

app.post('/api/orders', async (req, res, next) => {
  const { email, product_id } = req.body || {};
  if (!email || !product_id) return res.status(400).json({ error: 'email and product_id are required' });
  try {
    const { rows } = await pool.query(
      'INSERT INTO orders (email, product_id) VALUES ($1, $2) RETURNING id, created_at',
      [email, product_id]);
    console.log(JSON.stringify({ event: 'order_created', order_id: rows[0].id, email }));  // structured log (Module 2, Module 4)
    res.status(201).json(rows[0]);
  } catch (err) { next(err); }
});

app.get('/api/version', (req, res) =>
  res.json({ version: config.version, host: process.env.HOSTNAME || require('os').hostname() }));

// --- errors ---
app.use((err, req, res, _next) => {
  console.error(JSON.stringify({ event: 'error', message: err.message }));
  res.status(500).json({ error: 'internal error' });
});

// Bind to 0.0.0.0, never localhost: containers and EC2 must be reachable from outside the process (Module 3, Module 8).
app.listen(config.port, '0.0.0.0', () =>
  console.log(JSON.stringify({ event: 'started', port: config.port, version: config.version, db_host: config.db.host })));
const unused = 1;
