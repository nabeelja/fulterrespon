const express = require('express');
const pool = require('../db');
const router = express.Router();
const {getUsersession} = require('../redis'); // Import Redis client


router.post('/getdrvseg', async (req, res) => {
  try {
   let { session, prslat, prslong } = req.body;


    // Convert to numbers and validate
    prslat = parseFloat(prslat);
    prslong = parseFloat(prslong);
console.log("ssxxx1  "+session);
    if ( !session || isNaN(prslat) || isNaN(prslong) ) {
    //  return res.status(400).json({ error: "Invalid or missing parameters" });
    }

 
    const drv_id = await getUsersession(session);

console.log("ssxxx2  "+drv_id);
  
      if ( !drv_id) {
      return res.status(401).json({ error: "driver not found" });
    }

    if (drv_id==-1) {
      return res.status(406).json({ error: "user can not log to driver sec" });
    }
console.log("ssxxx3");

    const query = `
  SELECT 
    t.seg_id, 
    t.seg_dirc, 
    ST_AsGeoJSON(t.seg_loc, 20) AS near_seg,
    t.segpthsta
  FROM segments t
  WHERE ST_Distance(
    t.seg_loc::geography, 
    ST_SetSRID(ST_MakePoint($1, $2), 4326)::geography
  ) < 2000
`;
console.log("ssxxx4");
    // Execute query with parameterized values
   const result = await pool.query(query, [prslong, prslat]); 
 //const result = await pool.query(query); 
console.log("ssxxx5");
    res.json(result.rows);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: "Server error" });
  }
});

module.exports = router;
