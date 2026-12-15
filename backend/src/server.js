const express = require('express');
const cors = require('cors');
require('dotenv').config();

const app = express();
const PORT = process.env.PORT || 3000;

// Middleware
app.use(cors());
app.use(express.json());

// Routes
app.get('/api/health', (req, res) => {
  res.json({ status: 'OK', message: 'LearnLinkc Backend is running' });
});

// Courses endpoint
app.get('/api/courses', (req, res) => {
  res.json({
    courses: [
      { id: 1, title: 'JavaScript Basics', category: 'Programming' },
      { id: 2, title: 'React Advanced', category: 'Frontend' }
    ]
  });
});

// Error handling
app.use((err, req, res, next) => {
  console.error(err.stack);
  res.status(500).json({ error: 'Internal Server Error' });
});

app.listen(PORT, () => {
  console.log(`🚀 Server running on http://localhost:${PORT}`);
});
