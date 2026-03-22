const http = require('http');
const https = require('https');
const url = require('url');

const PORT = 3000;

const ALLOWED_HOSTS = [
  'simple-test-api-s02c.onrender.com',
  'generativelanguage.googleapis.com',
];

const server = http.createServer((req, res) => {
  res.setHeader('Access-Control-Allow-Origin', '*');
  res.setHeader('Access-Control-Allow-Methods', 'GET, POST, OPTIONS');
  res.setHeader('Access-Control-Allow-Headers', 'Content-Type');

  if (req.method === 'OPTIONS') {
    res.writeHead(204);
    res.end();
    return;
  }

  const targetUrl = req.url.startsWith('/') ? req.url.slice(1) : req.url;
  let parsed;
  try {
    parsed = new URL(targetUrl);
  } catch {
    res.writeHead(400);
    res.end('URL inválida');
    return;
  }

  if (!ALLOWED_HOSTS.includes(parsed.hostname)) {
    res.writeHead(403);
    res.end('Host não permitido');
    return;
  }

  const options = {
    hostname: parsed.hostname,
    port: 443,
    path: parsed.pathname + parsed.search,
    method: req.method,
    headers: {
      ...req.headers,
      host: parsed.hostname,
    },
  };
  delete options.headers['origin'];
  delete options.headers['referer'];

  const proxyReq = https.request(options, (proxyRes) => {
    res.writeHead(proxyRes.statusCode, {
      ...proxyRes.headers,
      'Access-Control-Allow-Origin': '*',
    });
    proxyRes.pipe(res);
  });

  proxyReq.on('error', (err) => {
    res.writeHead(502);
    res.end(`Erro no proxy: ${err.message}`);
  });

  req.pipe(proxyReq);
});

server.listen(PORT, () => {
  console.log(`Proxy CORS rodando em http://localhost:${PORT}`);
  console.log('Uso: http://localhost:3000/<URL_COMPLETA_DO_DESTINO>');
});
