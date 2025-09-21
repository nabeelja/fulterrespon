const express = require('express');
const pool = require('../db');
const router = express.Router();
const {getUsersession} = require('../redis'); // Import Redis client

router.post('/getusrseg', async (req, res) => {
  try {

   console.log("ssxxx2rtyu");
 let { session,prslat, prslong } =req.body;

    // Convert to numbers and validate
    prslat = parseFloat(prslat);
    prslong = parseFloat(prslong);
console.log("ssxxx1");


    
    if (  isNaN(prslat) || isNaN(prslong) ) {
      return res.status(400).json({ error: "Invalid or missing parameters" });
    }

 console.log("ssxxx1111")

//if ( !session) {
    // return res.status(401).json({ error: "user not found" });
   //}

  // const usr_id = await getUsersession(session);
  console.log("ssxxx2  "+usr_id);

   // if ( !usr_id) {
    // return res.status(401).json({  error: "user not found" });
  // }

console.log("ssxxx3");
    const query = `
      SELECT 
        t.seg_id, 
        t.seg_dirc, 
        ST_AsGeoJSON(t.seg_loc, 20) AS near_seg,segpthsta
      FROM segments t
      where  ST_Distance(t.seg_loc::geography, ST_SetSRID(ST_MakePoint($1, $2), 4326)::geography) <2000`;
console.log("ssxxx4");
    // Execute query with parameterized values
    const result = await pool.query(query, [prslat,prslong]); 
console.log("ssxxx5");
    res.json(result.rows);
  } catch (error) {
    console.error("❌ Server error:", error);
    res.status(500).json({ massge: error });
  }
});

module.exports = router;
