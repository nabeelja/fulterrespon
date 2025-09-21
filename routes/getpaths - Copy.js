const express = require('express');
const pool = require('../db');
const router = express.Router();

router.get('/getpaths', async (req, res) => {
  try {
    let { paths } = req.query;

    if (!paths) {
      return res.status(400).json({ error: "Missing required parameters" });
    }

    console.log('Received paths:', paths);

    // Convert paths to an array of integers
    const pathArray = Array.isArray(paths)
      ? paths.map(Number) // If already an array
      : paths.split(',').map(Number); // If received as a comma-separated string

   

    // Use IN clause for better SQL efficiency
    const placeholders = pathArray.map((_, index) => `$${index + 1}`).join(", ");
    const query = `SELECT path_id, sta1_id, sta2_id, pthstaset1, pthstaset2 FROM paths WHERE path_id IN (${placeholders})`;

    console.log("Generated SQL Query:", query);
    console.log("Query Parameters:", pathArray);

    const result = await pool.query(query, pathArray);
    res.json(result.rows);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: "Server error" });
  }
});

module.exports = router;
