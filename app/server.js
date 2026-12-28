cat > app/server.js << 'EOF'
const http = require('http');
const PORT = process.env.PORT || 3000;
const page = <!doctype html> \<html lang="en"> \<head>\<meta charset="utf-8">\<title>CloudScale\</title>\</head> \<body style="font-family:sans-serif;text-align:center;margin-top:20vh">   \<h1>CloudScale\</h1>   \<p>Deployed on AKS by Aishaa Hassan &amp; Saja Salah\</p> \</body> \</html>;
http.createServer((req, res) => {
  if (req.url === '/health') {
    res.writeHead(200, { 'Content-Type': 'application/json' });
    return res.end(JSON.stringify({ status: 'ok' }));
  }
  res.writeHead(200, { 'Content-Type': 'text/html; charset=utf-8' });
  res.end(page);
}).listen(PORT, () => console.log(Listening on ${PORT}));
