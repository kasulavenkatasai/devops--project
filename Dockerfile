FROM python:3.9-slim

WORKDIR /app

# copy only requirements first for layer caching
COPY app/requirements.txt ./requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

# copy app source
COPY app/ .

EXPOSE 5000

CMD ["python", "-u", "app.py"]
