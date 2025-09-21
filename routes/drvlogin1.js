require('dotenv').config();
const express = require("express");
const pool = require("../db"); // Database connection
const bcrypt = require("bcrypt");
const { srchUsersession,saveUsersession } = require('../redis'); // Import Redis client
const router = express.Router();

// Login API
router.post("/drvlogin", async (req, res) => {
  try {
    const { user_nam, password } = req.body;

    // Validate input
    if (!user_nam || !password) {
      return res.status(400).json({ error: "Username and password are required" });
    }

    // Check if user exists
    const userQuery = "SELECT drv_id, drv_ip, password, con_time FROM driver WHERE user_nam = $1";
    const userResult = await pool.query(userQuery, [user_nam]);

    if (userResult.rows.length === 0) {
      return res.status(400).json({ error: "Invalid username or password" });
    }

    const driver = userResult.rows[0];

    // Compare entered password with stored hashed password
  //  const isMatch = await bcrypt.compare(password, driver.password);
    if (password != driver.password) {
      return res.status(400).json({ error: "Invalid username or password" });
    }

    const lastLoginTime = new Date(driver.con_time);
    const now = new Date(); // Get current date-time
    const diffMs = Math.abs(now - lastLoginTime); // Absolute difference
    const minutes = Math.floor((diffMs % (1000 * 60 * 60)) / (1000 * 60));

    // Get client IP
    const curdrvip =  req.socket.remoteAddress;

    if (minutes < 20 && curdrvip !== driver.drv_ip) {
      return res.status(401).json({ error: "Account used" });
    }

    // Update driver IP and connection time
    const updateQuery = "UPDATE driver SET drv_ip = $1, con_time = $2 WHERE drv_id = $3";
    await pool.query(updateQuery, [curdrvip, now, driver.drv_id]);

    res.json({ drv_id: driver.drv_id });
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: "Server error" });
  }
});

module.exports = router;
