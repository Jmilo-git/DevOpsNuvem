FROM python:3.12-slim 
ARG APP_VERSION=V0
ENV APP_VERSION=$APP_VERSION
WORKDIR /app 
COPY app/requirements.txt . 
RUN pip install --no-cache-dir -r requirements.txt 
COPY app/ . 
EXPOSE 8080
CMD ["python", "app.py"]