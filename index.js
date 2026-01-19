const express = require('express');
const app = express();
const port = 3000;

// Simulated stages
app.get('/', (req, res) => {
  res.send('Runtime Stage: Application is running');
});

app.get('/deps', (req, res) => {
  res.send('Stage 1 (Dependencies): npm install executed');
});

app.get('/build', (req, res) => {
  res.send('Stage 2 (Build): Application files prepared');
});

app.get('/runtime', (req, res) => {
  res.send('Stage 3 (Runtime): Server responding to requests');
});

app.listen(port, () => {
  console.log(`App running at http://localhost:${port}`);
});
