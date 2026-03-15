const express = require('express');
const cors = require('cors');
require('dotenv').config();

const app = express();
app.use(cors());
app.use(express.json());

const pool = require('./db');

// POST /items — save new listing
app.post('/items', async (req, res) => {
  const { name, description, image_url, price, seller } = req.body;
  const result = await pool.query(
    'INSERT INTO items (name, description, image_url, price, seller) VALUES ($1,$2,$3,$4,$5) RETURNING *',
    [name, description, image_url, price, seller]
  );
  res.json(result.rows[0]);
});

// GET /items — all active listings
app.get('/items', async (req, res) => {
  const result = await pool.query(
    'SELECT * FROM items WHERE is_sold = false'
  );
  res.json(result.rows);
});

// GET /items/:id — single item
app.get('/items/:id', async (req, res) => {
  const result = await pool.query(
    'SELECT * FROM items WHERE id = $1',
    [req.params.id]
  );
  res.json(result.rows[0]);
});

// GET /user/:address — items by wallet
app.get('/user/:address', async (req, res) => {
  const result = await pool.query(
    'SELECT * FROM items WHERE seller = $1',
    [req.params.address]
  );
  res.json(result.rows);
});

app.listen(3001, () => console.log('API running on port 3001'));