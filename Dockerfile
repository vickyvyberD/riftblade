FROM public.ecr.aws/nginx/nginx-unprivileged:1.30-alpine
COPY index.html /usr/share/nginx/html/
# The same headers as netlify.toml
RUN printf '%s\n' \
    'add_header X-Content-Type-Options nosniff;' \
    'add_header Referrer-Policy no-referrer;' \
    'add_header Cache-Control "public, max-age=0, must-revalidate";' \
    > /etc/nginx/conf.d/headers.conf
