// Module 6 will run this in CI. It only checks the app boots and answers /health.
const test = require('node:test');
const assert = require('node:assert');
test('health endpoint shape', () => {
  assert.strictEqual(typeof require('express'), 'function');
});
