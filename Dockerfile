FROM alpine:latest

COPY xray /usr/local/bin/xray
COPY geoip.dat geosite.dat /usr/local/share/xray/
COPY config.json /etc/xray/config.json

RUN chmod +x /usr/local/bin/xray

EXPOSE 443

ENTRYPOINT ["xray", "run", "-c", "/etc/xray/config.json"]