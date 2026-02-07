FROM alpine:latest

# လိုအပ်တဲ့ packge များသွင်းခြင်း
RUN apk add --no-cache ca-certificates curl unzip

# Xray-core ကို ဒေါင်းလုဒ်ဆွဲပြီး သတ်မှတ်နေရာသို့ ထည့်ခြင်း
RUN curl -L -H "Cache-Control: no-cache" -o /tmp/xray.zip https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip && \
    unzip /tmp/xray.zip -d /usr/local/bin && \
    chmod +x /usr/local/bin/xray && \
    rm /tmp/xray.zip

# လိုအပ်တဲ့ Configuration ဖိုင်များ ကူးထည့်ခြင်း
COPY config.json /etc/xray/config.json
COPY start.sh /start.sh
RUN chmod +x /start.sh

# Railway ရဲ့ Dynamic Port ကို သုံးရန်
EXPOSE 8080

CMD ["/start.sh"]

