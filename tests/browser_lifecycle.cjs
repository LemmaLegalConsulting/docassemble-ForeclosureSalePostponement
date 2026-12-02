// Load BEFORE ALKiln's hooks: Cucumber runs After hooks in reverse registration
// order, so reports, screenshots, sign-out, and session deletion finish first.
const path = require('node:path');
const fs = require('node:fs');
const {Before, After, AfterAll} = require(path.join(process.env.ALKILN_PATH, 'node_modules/@cucumber/cucumber'));
const scope = require(path.join(process.env.ALKILN_PATH, 'lib/scope'));
const {closeOwnedBrowser} = require('./browser_cleanup.cjs');

function record(event, scenario, extra = {}) {
  fs.appendFileSync(path.join(scope.paths.artifacts, 'browser-lifecycle.jsonl'),
    JSON.stringify({event, scenario, ...extra}) + '\n');
}

Before({name: 'Require a fresh browser for each scenario', timeout: 5000}, function({pickle}) {
  if (scope.browser || scope.page) throw new Error('Browser state survived the previous scenario');
  record('scenario-start', pickle.name);
});

async function cleanup(name) {
  const browser = scope.browser;
  if (!browser) {
    scope.page = null;
    return;
  }
  const pid = browser.process()?.pid;
  record('cleanup-start', name, {pid});
  try {
    await closeOwnedBrowser(browser);
    record('browser-closed', name, {pid});
  } catch (error) {
    record('cleanup-failed', name, {pid, message: error.message});
    throw error;
  } finally {
    scope.page = null;
    scope.browser = null;
  }
}

After({name: 'Close the scenario browser after ALKiln reporting', timeout: 25000},
  async function({pickle}) { await cleanup(pickle.name); });

AfterAll({timeout: 25000}, async function() { await cleanup('after-all'); });
