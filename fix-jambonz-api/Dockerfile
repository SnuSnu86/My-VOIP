FROM ghcr.io/jambonz/api-server:latest
WORKDIR /opt/app
RUN npm install request
COPY encrypt-decrypt.js /opt/app/lib/utils/encrypt-decrypt.js
ENV ENCRYPTION_KEY=jambonzR0ck$jambonzR0ck$jambonzR0ck$ 