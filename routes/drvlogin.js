require('dotenv').config();
const express = require('express');
const bcrypt = require('bcrypt');
const pool = require('../db'); // Import PostgreSQL pool
const router = express.Router();
const { srchUsernam,saveUsersession} = require('../redis'); // Import Redis client

//const app = express();
//app.use(express.json());

// Get the secret key from the environment variables


// User login

 


router.post('/drvlogin', async (req, res) => {
    let { username, password } = req.body;
console.log("ssewewew2");

    username = username.trim();
    password = password.trim();

    try {
        // Check if user is already logged in (stored in Redis)
        
       console.log("ssewewew3    "+ username+"  "+password);
 if (!username || !password || username.trim() === '' || password.trim() === '')  {
      return res.status(400).json({ error: "Invalid or missing parameters" });
    }

  const found = await srchUsernam(username);
        if (found) {
             console.log("ssewewew4");
           
           return res.status(402).json({ message: 'User already logged in from another device' });
       }

        // Authenticate user in PostgreSQL
        const  query = `SELECT drv_id,password FROM driver WHERE username = $1`;
         
       const result = await pool.query(query, [username]);

        if (result.rows.length === 0) {
             console.log("ssewewew5");
            return res.status(403).json({ message: 'Invalid credentials' });
        }
           console.log("ssewewew6");
        const driver = result.rows[0];
 
          console.log("ssewewew7    " +password+"    "+driver.password
           +"    " +password.length+"    "+driver.password.length);

        const passwordMatch = await bcrypt.compare(password, driver.password.trim());
            console.log("ssewewew8   " +passwordMatch);
      // if (!passwordMatch) {
           //return res.status(403).json({ message: 'Invalid credentials' });
        //}
        //console.log(match ? '✅ Passwords match!' : '❌ Passwords do not match.');
    
       
    console.log("ssewewew9   " +driver.drv_id);

         const   drvsession= await saveUsersession('d',username,driver.drv_id);
        res.json({session:drvsession });
    } catch (err) {
        console.error(err);
        res.status(500).json({ message: 'Server error' });
    }
});


module.exports = router;