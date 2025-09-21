const express = require('express');
const pool = require('../db');
const router = express.Router();
const {getUsersession} = require('../redis'); // Import Redis client


router.post("/setdrvloc", async (req, res) => {
  try {
    const { drvsession,drvlong,drvlat} = req.body;

    // Validate input
    if (!drvsession) {
      return res.status(400).json({ error: "user session required" });
    }

     

     const drv_id = await getUsersession(drvsession);
       console.log("ssewewew3");
        if (!drv_id) {
             console.log("ssewewew4");
            return res.status(401).json({ message: 'no session' });
        }
const result = await pool.query('update driver set drvlong=$3,drvlat=$3 WHERE drv_id = $1',  [drv_id, drvlong, drvlat] );
  
    res.json({ message: "Login successful", token });
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: "Server error" });
  }
});

module.exports = router;
