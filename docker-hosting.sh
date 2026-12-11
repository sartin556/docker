docker run -d --name web -p 8080:80 nginx:alpine # образ nginx для создания поднятия сервера
curl callhost:8080 # страница в локал хосте
docker port web

curl -L localhost:8080 -o index.html

docker cp ./site/index.html web:/usr/share/nginx/html/index.html

docker cp ./site/terraria_prehardmode_guide.html web:/usr/share/nginx/html/index.html

docker run -d --name web-site -p 8085:80 -v "$(pwd)"/usr/site:/nginx/html:ro nginx:alpine