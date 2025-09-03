FROM python:3.9-slim

WORKDIR /app
COPY . /app

RUN pip install --upgrade pip setuptools wheel
RUN pip install -r requirements.txt

ENV PORT=5000
EXPOSE 5000

ENTRYPOINT ["python"]
CMD ["app.py"]

