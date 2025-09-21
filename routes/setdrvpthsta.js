const express = require('express');
const pool = require('../db');
const router = express.Router();
const {getUsersession} = require('../redis'); // Import Redis client


router.post("/setdrvpthsta", async (req, res) => {
  try {
    const { session, path_id,sta_id } = req.body;
 console.log("dfdfpp1  "+session+" xi "+path_id+" xi "+sta_id);
    // Validate input
    if (!session || !path_id || !sta_id) {
      return res.status(400).json({ error: "Email and password are required" });
    }

     const drv_id = await getUsersession(session);
       console.log("dfdfpp2");
        if (!drv_id) {
              console.log("dfdfpp3");
            return res.status(401).json({ message: 'no session' });
        }

    // Check if user exists
    const userQuery = "update driver set path_id=$1, sta_id=$2 WHERE drv_id  = $3";
    const userResult = await pool.query(userQuery, [path_id,sta_id,drv_id] );

 //   if (userResult.rowCount === 0) {
   //  return res.status(402).json({ error: "Invalid email or password" });
  // }

   
  
    res.json({message: 'no error' });
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: "Server error" });
  }
});

module.exports = router;
