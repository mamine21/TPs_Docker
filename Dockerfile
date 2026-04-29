FROM nginx:alpine
LABEL maintainer="amine@abbas.com" \
      description="serveur nginx pour le serveur static a partir de local"
RUN apk update && rm -rf /usr/share/nginx/html/*
ADD . /usr/share/nginx/html/
EXPOSE 80
ENTRYPOINT [ "/usr/sbin/nginx", "-g", "daemon off;" ]