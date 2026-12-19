// A server that stops cleanly: prints `ready`, runs until asked to stop,
// prints `bye` and exits 0.
//
// `I stop` asks politely first: SIGTERM on Linux and macOS, CTRL_BREAK on
// Windows. Node reports CTRL_BREAK as SIGBREAK, a different name from
// SIGINT, so a Windows server listens for it too.
const keepAlive = setInterval(() => {}, 1000);

function stop() {
  console.log('bye');
  // Let the event loop drain instead of calling process.exit(), which can
  // drop a pending stdout write.
  clearInterval(keepAlive);
}

const signals = ['SIGINT', 'SIGTERM'];
if (process.platform === 'win32') signals.push('SIGBREAK');
for (const signal of signals) process.on(signal, stop);

console.log('ready');
