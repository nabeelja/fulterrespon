const express = require('express');
const pool = require('../db');
const router = express.Router();
const {getUsersession} = require('../redis'); // Import Redis client

router.post('/getpaths', async (req, res) => {
  try {
    let {session,paths} = req.body;

console.log('Received session:  '+session);
   console.log('Received paths:  '+ paths);
 //console.log("Query Parameters:", paths.flat());



     if ( !paths) {
     
      return res.status(400).json({ error: "Missing required parameters" });
    }

 
    if (typeof paths === 'string') {
      paths = paths.split(',').map(Number).filter(n => !isNaN(n)); // Convert to array of numbers
    }

    if (!Array.isArray(paths) || paths.length === 0) {
      return res.status(400).json({ error: "Invalid paths parameter" });
    }

//const id = await getUsersession(session);

  //  if ( !id) {
   //   return res.status(401).json({ error: "no session" });
   // }

   // if (id==-1) {
     // return res.status(406).json({ error: "user can not log to driver sec" });
   // }


 
    // Convert paths to an array of integers
   const condition = paths
      .map((_, index) => `(path_id = $${index+1})`)
      .join(" OR ");
   

    
    const query = `SELECT path_id, sta1_id, sta2_id, pthstaset1, pthstaset2 FROM paths where ${condition}`;

    console.log("Generated SQL Query:", query);
   

    const result = await pool.query(query, paths.flat());
    res.json(result.rows);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: "Server error" });
  }
});

module.exports = router;
