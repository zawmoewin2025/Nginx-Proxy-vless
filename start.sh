#!/bin/sh

# Railway က ပေးတဲ့ PORT (ဥပမာ- 1234) ကို config ထဲမှာ အစားထိုးခြင်း
sed -i "s/8080/$PORT/g" /etc/xray/config.json

echo "Starting Xray on port $PORT..."
/usr/local/bin/xray -config /etc/xray/config.json

