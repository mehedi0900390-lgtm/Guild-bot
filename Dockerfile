FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    VIRTUAL_ENV=/opt/venv
ENV PATH="$VIRTUAL_ENV/bin:$PATH"

WORKDIR /app

RUN python3 -m venv $VIRTUAL_ENV

COPY requirements.txt .

RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir \
        aiohttp==3.9.5 \
        httpx==0.27.0 \
        requests==2.32.3 \
        pycryptodome==3.20.0 \
        protobuf==4.25.3 \
        colorama==0.4.6 \
        google-play-scraper==1.2.4 \
        urllib3==2.2.1

COPY . .

EXPOSE 8080

CMD ["python", "app.py"]
