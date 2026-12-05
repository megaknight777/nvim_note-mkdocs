# nvim_note-mkdocs

Локальный стенд для ведения конспектов в **Neovim** с мгновенной вставкой скриншотов из буфера обмена (`img-clip.nvim`) и живым рендерингом в браузере (**MkDocs Material**).

## Структура
- `docs/` — Markdown-заметки и вложенные папки `assets/` с изображениями.
- `mkdocs.yml` — конфигурация темы и расширений MkDocs Material.
- `nvim-config/` — конфигурация `lazy.nvim` и `img-clip.nvim` (вставка картинки по `<Space>p`).

## Запуск на localhost
```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
mkdocs serve -a 127.0.0.1:8000

*Проверка:* Выполните `ls -la ~/notes` — в директории должны появиться `.gitignore`, `requirements.txt`, `README.md` и папка `nvim-config/`.
