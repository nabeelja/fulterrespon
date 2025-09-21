const express = require("express");
const pool = require("../db"); // Database connection
const bcrypt = require("bcrypt");
const router = express.Router();
const {saveUsersession} = require('../redis'); // Import Redis client

// Login API
router.post("/usrreg", async (req, res) => {
  try {
    const { username, password } = req.body;
console.log("vbnmbbbb  ");
    // Validate input
    if (!username || !password) {
      return res.status(400).json({ error: "Username and password are required" });
    }

    // Check if user already exists
    const checkUser = await pool.query(
      'SELECT usr_id FROM users WHERE username = $1',
      [username]
    );

    if (checkUser.rows.length > 0) {
      console.log("User already exists");
      return res.status(401).json({ message: 'User already exists' });
    }

    // Hash the password
    const saltRounds = 10;
    const hashedPassword = await bcrypt.hash(password, saltRounds);

    // Insert new user
    const insertQuery = 'INSERT INTO users(username, password, pay_da) VALUES($1, $2, $3) RETURNING *';
    const values = [username, hashedPassword, '2000-01-01'];
    const insertResult = await pool.query(insertQuery, values);

    if (insertResult.rows.length === 0) {
      console.log("User insert failed");
      return res.status(404).json({ message: 'User not inserted' });
    }

     const user = insertResult.rows[0];
    // Optional: Save user session in Redis
  

    const   usersession= await saveUsersession('u',username,user.usr_id);
        res.json({session:usersession });

  } catch (error) {
    console.error("Server error:", error);
    res.status(500).json({ error: "Server error" });
  }
});

module.exports = router;
