const express = require('express');
const pool = require('../db');
const router = express.Router();
const {getUsersession} = require('../redis'); // Import Redis client


router.post('/getstations', async (req, res) => {
  try {
 

const {session,segments} =  req.body;;

    if (  !Array.isArray(segments) || segments.length == 0) {
      return res.status(400).json({ error: "Missing required parameters" });
    }

 //const id = await getUsersession(session);

   // if ( !id) {
    //  return res.status(401).json({ error: "driver not found" });
   // }

   // if (id==-1) {
     // return res.status(402).json({ error: "user can not log to driver sec" });
   // }

const condition = segments
      .map((_, index) => `(t5.seg_id = $${index+1})`)
      .join(" OR ");

 const query = `SELECT t5.seg_id,t3.path_id as pth_seg,t1.path_id as pth_sta,t1.sta_id,t4.sta_nam, ST_AsGeoJSON(t4.sta_loc, 20) AS sta_loc,t1.path_dirc
   
    
FROM paths t1
INNER JOIN path_seg t3 ON t3.seg_id = t1.seg_id
INNER JOIN stations t4 ON t4.sta_id = t1.sta_id
INNER JOIN path_seg t5 ON t5.path_id = t3.path_id
where ${condition}
ORDER BY t1.path_id,t5.seg_id`;

    // Execute query with parameterized values
    const result = await pool.query(query, segments.flat());
 let response = [];
    let segMap = new Map();

    result.rows.forEach(row => {
      if (!segMap.has(row.sta_id)) {
        segMap.set(row.sta_id, {
           seg_id: row.seg_id,
           pth_sta:row.pth_sta,
          sta_id: row.sta_id,
          sta_nam:row.sta_nam,
          sta_loc:row.sta_loc,
          path_sta: []
        });
        response.push(segMap.get(row.sta_id));
      }

     
        segMap.get(row.sta_id).path_sta.push({
          pth_seg: row.pth_seg,
          
        });
      
    });


 

    res.json(response);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: "Server error" });
  }
});


module.exports = router;
