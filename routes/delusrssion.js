const express = require('express');
const pool = require('../db');
const router = express.Router();



router.post("/login", async (req, res) => {
  try {
    const {usersession} = req.body;

    // Validate input
    if (!usersession) {
      return res.status(400).json({ error: "user session required" });
    }

     

      await delUsersession(usersession);
     
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: "Server error" });
  }
});

module.exports = router;
