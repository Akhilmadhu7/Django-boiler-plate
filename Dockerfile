FROM python:3.11

WORKDIR /code

COPY . .

RUN pip install --upgrade pip

RUN pip install --no-cache-dir -r requirements.txt