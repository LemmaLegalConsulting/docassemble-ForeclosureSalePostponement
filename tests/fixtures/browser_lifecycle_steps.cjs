// Loaded only for the explicit fault-injection run, never ordinary interviews.
const path = require('node:path');
const assert = require('node:assert/strict');
const {When, Then} = require(path.join(process.env.ALKILN_PATH, 'node_modules/@cucumber/cucumber'));
const scope = require(path.join(process.env.ALKILN_PATH, 'lib/scope'));
let previousPid;

When('I leave unclosable tabs for the cleanup regression', async () => {
  previousPid = scope.browser.process().pid;
  await scope.browser.newPage();
  for (const page of await scope.browser.pages()) page.close = () => new Promise(() => {});
});

Then('the cleanup regression should have a fresh browser', async () => {
  assert.ok(previousPid, 'Must run after the unclosable-tab scenario in the same Cucumber process');
  assert.notEqual(scope.browser.process().pid, previousPid, 'Chromium must not be reused across scenarios');
  assert.equal((await scope.browser.pages()).length, 1, 'Old extra tabs must not survive');
});

When('I make browser shutdown stall for the cleanup regression', async () => {
  scope.browser.close = () => new Promise(() => {});
});
