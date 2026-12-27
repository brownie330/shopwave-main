// api/server.test.js - starts the real server and calls it over HTTP.
const { test, before, after } = require('node:test');
const assert = require('node:assert/strict');
const { spawn } = require('node:child_process');

const PORT = 8099; // not 8080, so a running dev server never collides
const BASE = `http://127.0.0.1:${PORT}`;
let api;

async function waitForServer(url, attempts = 50) {
  for (let i = 0; i < attempts; i++) {
    try {
      return await fetch(url);
    } catch {
      await new Promise((r) => setTimeout(r, 100));
    }
  }
  throw new Error(`server did not answer at ${url}`);
}

before(async () => {
  // Copy our settings, but drop Node's hidden test marker so the server acts like a normal API.
  const childEnv = { ...process.env, PORT: String(PORT), APP_VERSION: 'v1.0.0' };
  delete childEnv.NODE_TEST_CONTEXT;
  api = spawn(process.execPath, ['server.js'], {
    cwd: __dirname,
    env: childEnv,
    stdio: ['ignore', 'ignore', 'inherit'], // show the server's error messages, if any
  });
  await waitForServer(`${BASE}/health`);
});

after(() => api.kill());

test('GET /health returns 200 and ok', async () => {
  const res = await fetch(`${BASE}/health`);
  assert.equal(res.status, 200);
  assert.equal(await res.text(), 'ok');
});

test('GET /api/version returns a semver-looking string', async () => {
  const res = await fetch(`${BASE}/api/version`);
  assert.equal(res.status, 200);
  const body = await res.json();
  assert.match(body.version, /^v\d+\.\d+\.\d+/);
});

test('GET /nope returns 404', async () => {
  const res = await fetch(`${BASE}/nope`);
  assert.equal(res.status, 404);
});
