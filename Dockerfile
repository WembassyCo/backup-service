FROM python:3.11-slim
RUN apt-get update && apt-get install -y postgresql-client cron awscli
WORKDIR /app
COPY app/ ./app/
RUN chmod +x app/backup.sh
ENV DB_NAME=mydb BACKUP_DIR=/backups
VOLUME /backups
CMD ["cron", "-f"]