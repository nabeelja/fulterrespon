const express = require("express");
const pool = require("../db"); // Database connection
const bcrypt = require("bcrypt");

const router = express.Router();
const { srchUsernam,saveUsersession} = require('../redis'); // Import Redis client

// Login API
router.post("/usrlogin", async (req, res) => {
  try {
    const { username, password } = req.body;

    // Validate input
   if (!username || !password) {
      return res.status(400).json({ error: "Username and password are required" });
    }

   // Check if user is already logged in (stored in Redis)
         const found = await srchUsernam(username);
       console.log("ssewewew3");
        if (found) {
             console.log("ssewewew4");
            return res.status(402).json({ message: 'User already logged in from another device' });
        }

   const result = await pool.query('SELECT usr_id,password,NOW()::date - pay_da::date AS days FROM users WHERE username = $1', [username]);
        if (result.rows.length === 0) {
             console.log("ssewewew5");
            return res.status(403).json({ message: 'Invalid credentials' });
        }
           console.log("ssewewew6");
        const user = result.rows[0];
        const passwordMatch = await bcrypt.compare(password, user.password);
        if (!passwordMatch) {
            return res.status(403).json({ message: 'Invalid credentials' });
        }

          const   usersession= await saveUsersession('u',username,user.usr_id);          

         if (user.days>365) {
           // return res.status(404).json({ session:usersession });
        }

         
        res.json({session:usersession });



    // Update user IP and connection time
  
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: "Server error" });
  }
});

module.exports = router;
