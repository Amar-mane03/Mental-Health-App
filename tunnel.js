const { spawn } = require('child_process');
const tunnel = spawn('cloudflared.exe', ['tunnel', '--url', 'http://localhost:3000'], {
    stdio: 'inherit',
    shell: true
});

tunnel.on('close', (code) => {
    console.log(`Tunnel exited with code ${code}`);
});
