// ============================================================================
// ВЕБ-САЙТ И JSON API НА ЯЗЫКЕ KARAAJ 1.0.0: site.aj
// Запуск: karaaj site.aj
// Адрес:  http://localhost:8080
// ============================================================================

айыр ПОРТ = 8080
айыр визиты = 0

функция обработчик(запрос)
    айыр путь = запрос["джол"]

    // 1. Встроенный JSON API: http://localhost:8080/api/info
    эгер путь == "/api/info" анда
        айыр инфо = версия()
        кайтар {
            "код": 200,
            "тип": "application/json; charset=utf-8",
            "текст": json_джаз({
                "язык": инфо["ат"],
                "версия": инфо["версия"],
                "автор": инфо["автор"],
                "система": инфо["система"],
                "визитов": визиты,
                "время": заман_тизгин()
            })
        }
    бют

    // 2. Главная страница: http://localhost:8080
    эгер путь == "/" анда
        визиты += 1
        айыр имя = "Къонакъ"
        эгер бармы(запрос["параметрле"], "ат") анда
            имя = запрос["параметрле"]["ат"]
        бют

        айыр html = """<!DOCTYPE html>
<html lang="krc">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>KaraAj 1.0.0 — Веб-сайт</title>
  <style>
    body { margin: 0; background: #000; color: #f2f2f2; font-family: -apple-system, sans-serif; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
    .card { background: #121212; border: 1px solid #2b2b2b; border-radius: 18px; padding: 32px; max-width: 520px; width: 92%; }
    .badge { display: inline-block; font-size: 11px; letter-spacing: 1.5px; text-transform: uppercase; color: #8e8e93; border: 1px solid #2b2b2b; padding: 4px 10px; border-radius: 6px; margin-bottom: 16px; }
    h1 { margin: 0 0 12px 0; font-size: 26px; }
    p { color: #a1a1a6; line-height: 1.5; margin-bottom: 20px; }
    .stat { background: #0a0a0a; border: 1px solid #242424; border-radius: 12px; padding: 14px 18px; margin-bottom: 20px; font-size: 14px; }
    .links { display: flex; gap: 10px; flex-wrap: wrap; }
    a { background: #fff; color: #000; text-decoration: none; padding: 10px 16px; border-radius: 10px; font-weight: 600; font-size: 14px; }
    a.sec { background: transparent; color: #fff; border: 1px solid #333; }
  </style>
</head>
<body>
  <div class="card">
    <div class="badge">KaraAj Web Server 1.0.0</div>
    <h1>Салам, """ + имя + """!</h1>
    <p>Бу веб-сайт толусу бла <strong>KaraAj 1.0.0</strong> программалау тилде ишлейди.</p>
    <div class="stat">
      📊 Открытий страницы: <b>""" + тизгин(визиты) + """</b><br>
      🕒 Время сервера: <b>""" + заман_тизгин() + """</b>
    </div>
    <div class="links">
      <a href="/?ат=Темирболат">/?ат=Темирболат</a>
      <a class="sec" href="/api/info" target="_blank">Открыть JSON API</a>
    </div>
  </div>
</body>
</html>"""
        кайтар {"код": 200, "тип": "text/html; charset=utf-8", "текст": html}
    бют

    кайтар {"код": 404, "текст": "<h1>404 — Бет табылмады</h1>"}
бют

чыгар "=== Веб-сайт KaraAj 1.0.0 запущен: http://localhost:" + тизгин(ПОРТ) + " ==="
сайт_ач(ПОРТ, обработчик)
