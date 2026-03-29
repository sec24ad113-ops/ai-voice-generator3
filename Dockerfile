FROM python:3.10-slim

WORKDIR /app

ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Asia/Kolkata
ENV HOME=/app

RUN apt-get update && apt-get install -y \
    ffmpeg \
    libsndfile1 \
    git \
    espeak-ng \
    tzdata \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

RUN mkdir -p static/audio

EXPOSE 7860

CMD ["python", "app.py"]
