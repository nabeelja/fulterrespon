const express = require('express');
const pool = require('../db');
const router = express.Router();
const {getUsersession} = require('../redis'); // Import Redis client

router.post('/getstations', async (req, res) => {
  try {
 
let { session,stations} = req.body;

if (  !stations) {
      return res.status(400).json({ error: "Invalid or missing parameters" });
    }


   // const id = await getUsersession(session);


  

  if (typeof stations === 'string') {
      stations = stations.split(',').map(Number).filter(n => !isNaN(n)); // Convert to array of numbers
    }

    if (!Array.isArray(stations) || stations.length === 0) {
      return res.status(400).json({ error: "Invalid paths parameter" });
    }

 //  if ( !id) {
   //   return res.status(401).json({ error: "driver not found" });
  //  }

    // if (id==-1) {
    //  return res.status(406).json({ error: "user can not log to driver sec" });
   // }

    console.log('Received stations:', stations );
 console.log("ssssdddd:", stations.flat());

const condition = stations
      .map((_, index) => `(sta_id = $${index+1})`)
      .join(" OR ");

 const query = `SELECT sta_id, sta_nam, stalat, stalong	FROM stations where ${condition}`;

    // Execute query with parameterized values
    const result = await pool.query(query, stations.flat());

 res.json(result.rows);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: "Server error" });
  }
});


module.exports = router;
