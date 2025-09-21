const express = require('express');
const pool = require('../db');
const router = express.Router();
//const {getUsersession} = require('../redis'); // Import Redis client



// Get Items API
router.post('/getitems', async (req, res) => {
  try {
    let { item_id } = req.body;

    console.log("Received item_id:", item_id);

    // Validate input
    if (!item_id || isNaN(item_id)) {
      return res.status(400).json({ error: "Valid item_id is required" });
    }

    item_id = Number(item_id); // Ensure it's a number

    // Fetch items
    const query = `
      SELECT item_id, detail, imageurl, weburl, stuitem 
      FROM items 
      WHERE item_id > $1 
      LIMIT 10
    `;
    const userResult = await pool.query(query, [item_id]);

    // Send response
    res.json(userResult.rows);
  } catch (error) {
    console.error("Error fetching items:", error);
    res.status(500).json({ error: "Server error" });
  }
});

module.exports = router;
