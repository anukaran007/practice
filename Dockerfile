FROM nginx:latest
WORKDIR /app
COPY /website/app
RUN apt update && apt install nginx

VOLUME /app/volume_mount
CMD ["curl", "--version"]




FROM httpd:latest
COPY /app/var/nginx/html ./website/app/var/nignx/html/
EXPOSE 8080
ENTRYPOINT [ "sleep"]
CMD ["1d"]




docker run -d -p 8080:8080 my-java-app


docker build -t my-java-app .
docker run -d -p 8080:80 my-java-app




FROM node:16-alpine as


WORKDIR /app
COPY package*.json ./
RUN ADDUSER -D karandevops
ENV . .
USER karandevops:group
RUN npm install
RUN npm run build




FROM nginx:latest
COPY --from=build /app/dist /usr/share/nginx/html/
COPY nginx.conf /etc/nginx/nginx.conf
EXPOSE 8080
 ENTRYPOINT ["nginx" "-g"]
 CMD ["curl" , "--version"]


 docker build -d -P nginx:tag nginx

 docker run -t my_nignx 