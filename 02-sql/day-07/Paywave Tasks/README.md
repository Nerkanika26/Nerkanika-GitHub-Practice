## PayWave Company Story

PayWave is a digital wallet application operating in Pune. It allows users to pay shops, send money to friends, pay bills and recharge mobiles.

When a new user registers, their details are stored in the `users` table. If they join through a cashback campaign, the campaign is linked using `signup_campaign`.

When a user makes a payment, the payment details are stored in the `transactions` table. It connects with the `users` table and, for merchant payments, the `merchants` table.

If a payment receives cashback, the cashback amount and campaign details are recorded in the transaction.

When a user requests a refund, the refund details are stored in the `refunds` table and linked to the original transaction using `txn_id`.

PayWave uses this data to analyse payment performance, merchant activity, refunds, cashback campaigns and customer retention using SQL.