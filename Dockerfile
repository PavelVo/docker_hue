FROM gethue/hue:latest

# Активируем виртуальное окружение Hue и ставим нужную библиотеку
RUN . /usr/share/hue/build/env/bin/activate \
    && pip install --no-cache-dir mozilla-django-oidc

# (опционально) Убираем polars и ставим polars-lts-cpu, как раньше
# RUN . /usr/share/hue/build/env/bin/activate \
#     && pip uninstall -y polars \
#     && pip install --no-cache-dir polars-lts-cpu

# Запуск supervisor (как в оригинальном образе)
CMD ["/usr/share/hue/build/env/bin/supervisor"]
