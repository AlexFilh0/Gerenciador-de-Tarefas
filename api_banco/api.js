const express = require('express');
const { Pool } = require('pg');
const cors = require('cors');

const app = express();
app.use(cors());
app.use(express.json());

const pool = new Pool({
  user: 'postgres',
  host: 'localhost',
  database: 'tarefas',
  password: '---------',
  port: 5432,
});

app.get('/tarefas', async (req, res) => {
  const result = await pool.query('SELECT * FROM tarefas');
  res.json(result.rows);
});


app.listen(3000, () => {
  console.log('Servidor rodando na porta 3000');
});