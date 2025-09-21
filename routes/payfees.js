const express = require('express');
//const Stripe = require('stripe');
const cors = require('cors');
const router = express.Router();
require('dotenv').config();

const app = express();
//const stripe = Stripe(process.env.STRIPE_SECRET_KEY);

app.use(cors());
app.use(express.json());

app.post('/payfees', async (req, res) => {
  try {
    const { amount } = req.body; // amount in cents

   // const paymentIntent = await stripe.paymentIntents.create({
    //  amount,
    //  currency: 'usd',
     // automatic_payment_methods: { enabled: true },
  //  });

    res.send({
      clientSecret: paymentIntent.client_secret,
    });
  } catch (err) {
    res.status(400).send({ error: err.message });
  }
});

module.exports = router;

//app.listen(3000, () => console.log('Server running on http://localhost:3000'));
