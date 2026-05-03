FROM python:3.11-slim

# Installiere git, damit Docker den Code klonen kann
RUN apt-get update && apt-get install -y git && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# 1. Klone das Repository direkt in das Arbeitsverzeichnis
# Wir nutzen "." um den Inhalt direkt in /app zu haben
RUN git clone https://github.com/philippoo66/optolink-splitter.git .

# 2. Installiere die Python-Abhängigkeiten
RUN pip install --no-cache-dir pyserial paho-mqtt requests

# 3. Berechtigungen setzen
RUN chmod +x optolinkvs2_switch.py

# Startbefehl
ENTRYPOINT ["python", "./optolinkvs2_switch.py"]