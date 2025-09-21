const express = require('express');
const { delUsersession } = require('../redis'); // Import Redis client

const router = express.Router();

// User logout
router.post('/logout', async (req, res) => {
    const { sessionToken } = req.body;

    try {
        // Remove session from Redis
        await delUsersession(sessionToken);
        res.json({ message: 'Logout successful' });
    } catch (err) {
        console.error(err);
        res.status(500).json({ message: 'Server error' });
    }
});

module.exports = router;
