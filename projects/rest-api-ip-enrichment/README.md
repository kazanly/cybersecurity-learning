# REST API: обогащение IP-адресов (IOC enrichment)

Учебный мини-проект: обогащение IP-адресов через публичный REST API (ip-api.com).
На входе — IP, на выходе — страна, провайдер (ISP/org) и автономная система (ASN).
Это базовый приём триажа в SOC/мониторинге: быстро понять, «чей» подозрительный адрес.

## Что демонстрирует
- **REST API** — запрос к стороннему сервису по HTTP.
- **Метод GET** — получение данных.
- **Коды ответов** — 200 (успех), 404 (не найдено).
- **JSON** — разбор структурированного ответа.
- Инструменты: `curl`, `python3 -m json.tool`.

## Как запустить
    chmod +x enrich_ip.sh
    ./enrich_ip.sh 8.8.8.8

## Пример
Легитимный адрес (Google DNS):

    ./enrich_ip.sh 8.8.8.8
    -> country: United States, org: Google Public DNS, as: AS15169 Google LLC

Подозрительный C2-адрес (из учебной лабы Red Stealer, CyberDefenders):

    ./enrich_ip.sh 5.42.92.211
    -> country: Russia (Kolomna), org: CJSC Kolomna-Sviaz TV, as: AS39493

Вывод аналитика: легитимная инфраструктура живёт на крупных облачных ASN,
а C2 — на мелком региональном провайдере. У адреса разные «паспорта».

## Заметки по REST
- Запрос = метод + URL; ответ = HTTP-код + тело (обычно JSON).
- Не все API сигналят ошибку кодом: ip-api.com всегда отвечает 200 и кладёт
  ошибку в тело (`"status":"fail"`), а, например, GitHub API отдаёт честный 404.
  Поэтому проверять надо И код ответа, И тело.

## Проверка кодов ответа
    curl -s -o /dev/null -w "%{http_code}\n" "https://api.github.com"                      # 200
    curl -s -o /dev/null -w "%{http_code}\n" "https://api.github.com/repos/kazanly/none1"  # 404
