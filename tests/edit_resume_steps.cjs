// Browser interactions only: do not inject answers into the server's dictionary.
const path = require('node:path');
const fs = require('node:fs');
const assert = require('node:assert/strict');
const {execFileSync} = require('node:child_process');
const {When, Then} = require(path.join(process.env.ALKILN_PATH, 'node_modules/@cucumber/cucumber'));
const scope = require(path.join(process.env.ALKILN_PATH, 'lib/scope'));

When('the isolated interview clock is {string}', async instant => {
  assert.ok(process.env.FORECLOSURE_TEST_CLOCK_FILE, 'Requires --clock-tests');
  assert.ok(!Number.isNaN(Date.parse(instant)), 'Clock must be an ISO instant');
  fs.writeFileSync(process.env.FORECLOSURE_TEST_CLOCK_FILE, instant + '\n');
});

When('I save a download of {string} as {string}', {timeout: 90000}, async (file, saved) => {
  for (const name of [file, saved]) assert.equal(path.basename(name), name);
  assert.ok(!fs.existsSync(path.join(scope.paths.scenario, saved)), 'Snapshot already exists');
  await scope.steps.download(scope, file);
  fs.renameSync(path.join(scope.paths.scenario, file), path.join(scope.paths.scenario, saved));
});

When('I save the instructions PDF as {string}', {timeout: 90000}, async saved => {
  assert.equal(path.basename(saved), saved);
  const data = await scope.page.evaluate(async () => {
    const link = [...document.querySelectorAll('#daquestion a')].find(a =>
      a.href.includes('next_steps') && new URL(a.href).pathname.endsWith('.pdf'));
    if (!link) throw Error('No printable instructions PDF link');
    const response = await fetch(link.href);
    if (!response.ok) throw Error('Instructions download failed: ' + response.status);
    const blob = await response.blob();
    return new Promise((resolve, reject) => {
      const reader = new FileReader();
      reader.onload = () => resolve(reader.result);
      reader.onerror = () => reject(Error('Instructions download unreadable'));
      reader.readAsBinaryString(blob);
    });
  });
  const bytes = Buffer.from(data, 'binary');
  assert.equal(bytes.subarray(0, 5).toString(), '%PDF-');
  const destination = path.join(scope.paths.scenario, saved);
  assert.ok(!fs.existsSync(destination), 'Snapshot already exists');
  fs.writeFileSync(destination, bytes);
});

When('I reopen this saved interview in a new tab', {timeout: 90000}, async () => {
  const original = scope.page;
  const vars = await original.evaluate(() => get_interview_variables());
  assert.ok(vars.uid && vars.i, 'Server must identify the saved interview');
  const url = new URL('/interview', original.url());
  url.searchParams.set('i', vars.i);
  url.searchParams.set('session', vars.uid);
  const next = await original.browser().newPage();
  next.setDefaultTimeout(scope.timeout);
  scope.page = next;
  await original.close();
  await next.goto(url.toString(), {waitUntil: 'networkidle0'});
  await next.waitForSelector('#daquestion');
  const resumed = await next.evaluate(() => get_interview_variables());
  assert.equal(resumed.uid, vars.uid, 'Must resume the same persisted session');
  assert.equal(resumed.i, vars.i, 'Must resume the same interview file');
});

Then('this help screen should offer no document downloads', async () => {
  const links = await scope.page.$$eval('#daquestion a', links => links.map(a => a.href));
  assert.ok(!links.some(href => /\/file\b|\.pdf(?:\?|$)|\.docx(?:\?|$)/i.test(href)),
    'A help screen must not expose document download links');
});

Then('the remaining owner should not offer removal', async () => {
  const rows = await scope.page.$$('#daquestion table tbody tr');
  assert.equal(rows.length, 1, 'Exactly one owner must remain');
  assert.equal(await rows[0].$('a.daremovebutton'), null,
    'The sole owner must not be removable from an affidavit that requires an owner');
});

When('I edit owner number {int}', {timeout: 90000}, async number => {
  const rows = await scope.page.$$('#daquestion table tbody tr');
  assert.ok(rows[number - 1], 'Owner row must exist');
  const links = await rows[number - 1].$$('a');
  let link;
  for (const candidate of links) {
    if ((await candidate.evaluate(e => e.innerText.trim())) === 'Edit') link = candidate;
  }
  assert.ok(link, 'Owner row must offer an edit control');
  await scope.tapElementAndNavigate(scope, {elem: link});
});

When('I remove owner number {int} and confirm', {timeout: 90000}, async number => {
  const rows = await scope.page.$$('#daquestion table tbody tr');
  assert.ok(rows[number - 1], 'Owner row must exist');
  const link = await rows[number - 1].$('a.daremovebutton');
  assert.ok(link, 'Owner must offer confirmed removal');
  scope.page.once('dialog', dialog => dialog.accept());
  await link.click();
  await scope.page.waitForFunction(count =>
    document.querySelectorAll('#daquestion table tbody tr').length === count,
    {timeout: scope.timeout}, rows.length - 1);
});

Then('the downloaded PDF {string} should have {int} owner signature lines', async (file, count) => {
  const text = execFileSync('pdftotext', [path.join(scope.paths.scenario, file), '-'], {encoding: 'utf8'});
  assert.equal((text.match(/^Owner signature\s*$/gm) || []).length, count);
});
