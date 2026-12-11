docker run -d --name web nginx:alpine   # запустить в фоне (-d) с именем
docker ps                    # запущенные контейнеры
docker ps -a                 # все, включая остановленные
docker logs web              # что контейнер вывел
docker logs -f web           # следить за логами (Ctrl+C — выход)
docker exec -it web sh       # зайти внутрь работающего контейнера
docker stop web              # остановить
docker start web             # запустить снова
docker rm web                # удалить (сначала остановить или rm -f)
docker run --rm alpine date  # --rm: удалить сразу после завершения
docker inspect web           # всё о контейнере в формате JSON
docker system prune          # убрать весь мусор
docker pull nginx:alpine     # скачать образ (alpine — тег, то есть вариант)
docker images                # список образов
docker rmi nginx:alpine      # удалить образ