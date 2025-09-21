require('dotenv').config(); // Load environment variables
//const redis = require('./redis');
const { v4: uuidv4 } = require('uuid');
const { createClient } = require('redis');
const redisClient = createClient({
  socket: {
    host: process.env.REDIS_HOST,
    port: process.env.REDIS_PORT,
  },
  username: process.env.REDIS_USER,
  password: process.env.REDIS_PASSWORD,
});
redisClient.connect();
 // .then(() => console.log('✅ Connected to Redis'))
  //.catch(err => console.error('❌ Redis connection failed:', err));

async function srchUsernam(username) {
    const existingusername = await redisClient.get(`username:${username}`);
    if (existingusername) {

    
   
        console.log(`User ${username} already has a session with token`);
        return true;
    }
}



async function saveUsersession(usrtyp,username,id) {
   // const existingSessionToken = await redisClient.get(`username:${username}`);
   // if (existingSessionToken) return null;

    const sessionToken = uuidv4();
  //  const connectionTime = new Date();
    const EXPIRATION_TIME = 1 * 60;  // 1 minutes in seconds   //24 * 60 * 60; one day

    await redisClient.set(`session:${sessionToken}`, JSON.stringify({ usrtyp,username,id}), {
        EX: EXPIRATION_TIME
    });

    await redisClient.set(`username:${username}`, sessionToken, {
        EX: EXPIRATION_TIME
    });

   // console.log(`User ${username} assigned a new session token: ${sessionToken} at ${connectionTime}`);
    return sessionToken;
}

async function getUsersession(sessionToken,utyp) {
    if (!sessionToken) return null;

    const sessionData = await redisClient.get(`session:${sessionToken}`);
    if (sessionData) {
        const {usrtyp,id} = JSON.parse(sessionData);
       if(utyp=='d'&& usrtyp=='u') 
         {
          return  -1
         }
      
        return  id;
    }

 //   return null;
}

async function delUsersession(sessionToken) {
    const sessionData = await redisClient.get(`session:${sessionToken}`);
    if (sessionData) {
        const { username } = JSON.parse(sessionData);
        await redisClient.del(`session:${sessionToken}`);
        await redisClient.del(`username:${username}`);
    }
}

module.exports = {
    srchUsernam,
    saveUsersession,
    getUsersession,
    delUsersession
};
