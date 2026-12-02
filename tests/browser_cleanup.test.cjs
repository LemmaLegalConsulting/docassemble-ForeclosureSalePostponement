const {test} = require('node:test');
const assert = require('node:assert/strict');
const {spawn} = require('node:child_process');
const {once} = require('node:events');
const {closeOwnedBrowser} = require('./browser_cleanup.cjs');

async function childFor(t) {
  const child = spawn(process.execPath, ['-e', 'setInterval(() => {}, 1000)']);
  await once(child, 'spawn');
  t.after(() => { if (child.exitCode === null && child.signalCode === null) child.kill('SIGKILL'); });
  return child;
}

test('successful close waits for its owned browser process to exit', async t => {
  const child = await childFor(t);
  const pid = await closeOwnedBrowser({process: () => child, close: async () => {
    const exit = once(child, 'exit');
    child.kill('SIGTERM');
    await exit;
  }});
  assert.equal(pid, child.pid);
  assert.equal(child.signalCode, 'SIGTERM');
});

test('a hung close kills only the owned child and fails instead of passing', async t => {
  const child = await childFor(t);
  const unrelated = await childFor(t);
  await assert.rejects(closeOwnedBrowser({process: () => child, close: () => new Promise(() => {})},
    {closeTimeoutMs: 100, exitTimeoutMs: 2000}), /Browser.close exceeded/);
  assert.equal(child.signalCode, 'SIGKILL');
  assert.equal(unrelated.signalCode, null);
  assert.equal(unrelated.exitCode, null);
});

test('a rejected close is reported after terminating the owned child', async t => {
  const child = await childFor(t);
  await assert.rejects(closeOwnedBrowser({process: () => child, close: async () => {
    throw new Error('CDP disconnected');
  }}), /CDP disconnected/);
  assert.equal(child.signalCode, 'SIGKILL');
});

test('a close that leaves its process alive fails and terminates that child', async t => {
  const child = await childFor(t);
  await assert.rejects(closeOwnedBrowser({process: () => child, close: async () => {}},
    {closeTimeoutMs: 100, exitTimeoutMs: 100}), /Browser process exit exceeded/);
  assert.equal(child.signalCode, 'SIGKILL');
});
