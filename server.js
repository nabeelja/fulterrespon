const express = require('express');
const cors = require('cors');

const getstations = require('./routes/getstations');
const getdriver = require('./routes/getdriver');
const getdrvseg = require('./routes/getdrvseg');
const getusrseg = require('./routes/getusrseg');
const drvlogin = require('./routes/drvlogin');
const usrlogin = require('./routes/usrlogin');
const logout = require('./routes/logout');
const getitems = require('./routes/getitems');
const getpaths = require('./routes/getpaths');
const setdrvpthsta = require('./routes/setdrvpthsta');
const usrreg = require('./routes/usrreg');
const payfees = require('./routes/payfees');


const app = express();
app.use(cors());
app.use(express.json());

// Use routes
app.use('/stations', getstations);
app.use('/driver', getdriver);
app.use('/drvsegments', getdrvseg);
app.use('/usrsegments', getusrseg);
app.use('/drvlogns', drvlogin);
app.use('/usrlogns', usrlogin);
app.use('/logouts', logout);
app.use('/items', getitems);
app.use('/paths', getpaths);
app.use('/setdriver',setdrvpthsta);
app.use('/register',usrreg);
app.use('/payment',payfees);

// Start the server
const HOST = '0.0.0.0'; // Allow connections from any IP
const PORT = process.env.PORT || 3000;
app.listen(PORT, HOST, () => {
    console.log(`Server running on http://${HOST}:${PORT}`);
});
