const express = require("express");
const pool = require("../db");
const router = express.Router();

router.post("/getdriver", async (req, res) => {
  try {
    let { sta_lat, sta_long, prslat, prslong, path_sta,session} = req.body;

    // Validate input
    if (!sta_lat || !sta_long || !prslat || !prslong || !path_sta) {
      return res.status(400).json({ error: "Missing required parameters" });
    }

    console.log("sss11   "+path_sta);

    // Convert `path_sta` from a string to an array of numbers
    if (typeof path_sta === "string") {
      path_sta = path_sta.split(",").map(Number).filter(n => !isNaN(n));
    }

    if (!Array.isArray(path_sta) || path_sta.length === 0) {
      return res.status(400).json({ error: "Invalid paths parameter" });
    }

    console.log("sss13");

    // Distance Calculation
    const dprssta = `
      ST_Distance(
        ST_SetSRID(ST_MakePoint($1, $2), 4326), 
        ST_SetSRID(ST_MakePoint($3, $4), 4326)
      )
    `;

    console.log("sss14");

    // Build Dynamic OR Condition for Path IDs
    const condition = path_sta
      .map((_, index) => `(t1.path_id = $${index + 5})`)
      .join(" OR ");

    console.log("sss14  ", condition);

    // Generate SQL Query
    const queries = `
      SELECT t1.drv_nam, t1.car_num,  ST_Distance( geography(ST_SetSRID(ST_MakePoint(t1.drvlat, t1.drvlong), 4326)), 
         geography(ST_SetSRID(ST_MakePoint(t1.drvlat, $4), 4326))) + ST_Distance( geography(ST_SetSRID(ST_MakePoint($3, $4), 4326)), 
         geography(ST_SetSRID(ST_MakePoint(t1.drvlat, $4), 4326))) AS drv_dis,ctype,COUNT(*) OVER() AS car_sum 
            
      FROM driver t1 
      WHERE ST_Distance(ST_SetSRID(ST_MakePoint(t1.drvlat, t1.drvlong), 4326), ST_SetSRID(ST_MakePoint($1, $2), 4326)) > (${dprssta}) 
        AND (${condition}) 
      ORDER BY drv_dis ASC 
      LIMIT 20;
    `;

    console.log("sss15   ", queries);

    // Construct Query Parameters
    const params = [sta_lat, sta_long, prslat, prslong, ...path_sta];

    // Execute Query
    const result = await pool.query(queries, params);

    // Return JSON Response
    res.json(result.rows);
  } catch (error) {
    console.error("Database error:", error);
    res.status(500).json({ error: "Server error" });
  }
});

module.exports = router;
