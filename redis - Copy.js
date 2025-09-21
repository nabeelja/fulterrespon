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

async function srchUsersession(username) {
    const existingSessionToken = await redisClient.get(`username:${username}`);
    if (existingSessionToken) {
        console.log(`User ${username} already has a session with token: ${existingSessionToken}`);
        return false;
    }
}

async function saveUsersession(username,drv_id) {
    const existingSessionToken = await redisClient.get(`username:${username}`);
    if (existingSessionToken) return null;

    const sessionToken = uuidv4();
    const connectionTime = new Date();
    const EXPIRATION_TIME = 24 * 60 * 60;

    await redisClient.set(`session:${sessionToken}`, JSON.stringify({ username,drv_id,connectionTime }), {
        EX: EXPIRATION_TIME
    });

    await redisClient.set(`username:${username}`, sessionToken, {
        EX: EXPIRATION_TIME
    });

    console.log(`User ${username} assigned a new session token: ${sessionToken} at ${connectionTime}`);
    return sessionToken;
}

async function getUsersession(sessionToken) {
    if (!sessionToken) return null;

    const sessionData = await redisClient.get(`session:${sessionToken}`);
    if (sessionData) {
        const { username,drv_id,connectionTime } = JSON.parse(sessionData);
        const newda = new Date();
        const oldTime = new Date(connectionTime);
        const timeDifference = newda - oldTime;

        if (timeDifference > 30 * 60 * 1000) {
            await redisClient.del(`session:${sessionToken}`);
            await redisClient.del(`username:${username}`);
            return null;
        }

        await redisClient.set(`session:${sessionToken}`, JSON.stringify({ username,drv_id,connectionTime: newda.toISOString() }));
        return  drv_id;
    }

    return null;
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
    srchUsersession,
    saveUsersession,
    getUsersession,
    delUsersession
};
