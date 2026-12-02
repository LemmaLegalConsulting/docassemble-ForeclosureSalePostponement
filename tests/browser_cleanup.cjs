// Shut down only the browser process owned by this scenario. A failed cleanup
// remains a failed test even if terminating the child recovers the runner.
async function bounded(operation, milliseconds, label) {
  let timer;
  try {
    return await Promise.race([
      Promise.resolve().then(operation),
      new Promise((_, reject) => {
        timer = setTimeout(() => reject(new Error(`${label} exceeded ${milliseconds}ms`)), milliseconds);
      }),
    ]);
  } finally {
    clearTimeout(timer);
  }
}

function hasExited(child) {
  return child.exitCode !== null || child.signalCode !== null;
}

async function waitForExit(child, milliseconds) {
  if (hasExited(child)) return;
  let exited;
  try {
    await bounded(() => new Promise(resolve => {
      exited = resolve;
      child.once('exit', exited);
      if (hasExited(child)) resolve();
    }), milliseconds, 'Browser process exit');
  } finally {
    if (exited) child.removeListener('exit', exited);
  }
}

async function closeOwnedBrowser(browser, {closeTimeoutMs = 15000, exitTimeoutMs = 3000} = {}) {
  const child = browser.process();
  if (!child || !child.pid) throw new Error('Expected an owned local Chromium process');
  try {
    await bounded(() => browser.close(), closeTimeoutMs, 'Browser.close');
    await waitForExit(child, exitTimeoutMs);
  } catch (error) {
    if (!hasExited(child)) child.kill('SIGKILL');
    try {
      await waitForExit(child, exitTimeoutMs);
    } catch (exitError) {
      throw new AggregateError([error, exitError], `Browser cleanup failed for PID ${child.pid}`);
    }
    throw new Error(`Browser cleanup failed for PID ${child.pid}: ${error.message}`, {cause: error});
  }
  return child.pid;
}

module.exports = {closeOwnedBrowser};
