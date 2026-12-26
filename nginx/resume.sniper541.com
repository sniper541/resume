server {

    server_name resume.sniper541.com;

    root /opt/project/resume.sniper541/site;
    index index.html;
    charset utf-8;
    gzip_proxied any;
    gzip_vary on;
    gzip_types text/css application/javascript image/svg+xml;

    location / {
        try_files $uri $uri/ /index.html;
    }

    location ~* \.(css|js|png|jpg|jpeg|gif|ico|svg|webp|woff|woff2|ttf|eot|pdf)$ {
        try_files $uri =404;
        expires 7d;
        access_log off;
    }

    listen [::]:443 ssl ipv6only=on; # managed by Certbot
    listen 443 ssl; # managed by Certbot
    ssl_certificate /etc/letsencrypt/live/resume.sniper541.com/fullchain.pem; # managed by Certbot
    ssl_certificate_key /etc/letsencrypt/live/resume.sniper541.com/privkey.pem; # managed by Certbot
    include /etc/letsencrypt/options-ssl-nginx.conf; # managed by Certbot
    ssl_dhparam /etc/letsencrypt/ssl-dhparams.pem; # managed by Certbot

}
server {
    if ($host = resume.sniper541.com) {
        return 301 https://$host$request_uri;
    } # managed by Certbot


    listen 80;
    listen [::]:80;

    server_name resume.sniper541.com;
    return 404; # managed by Certbot


}