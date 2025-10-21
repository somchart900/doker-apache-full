# run dev (default docker-compose.yml) ใน path 
docker compose up -d

#path
docker compose -f production.yml up -d
docker compose -f /path/to/docker-production.yml up -d

#new add

docker run --rm -v apache_project:/data -v "$(pwd)/project:/source busybox cp -r /source/. /data" 
#เปลี่ยนเจ้าของ
docker run --rm -v apache_project:/data busybox chown -R 33:33 /data

docker exec -it apache bash
docker exec -it apache ls -l /var/www/html






#cron job (optional)
chmod +x backup-mysql.sh
./backup-mysql.sh

crontab -e

0 2 * * * /path/to/project/backup-mysql.sh >> /path/to/project/backup.log 2>&1



#ย่อชือให้ terminal จะได้พิ่มสั้นลง
alias artisan="docker exec -it apache php artisan"
alias composer="docker exec -it apache composer"

sudo apt update
sudo apt install dos2unix -y
แปลงไฟล์ backup-mysql.sh เป็น LF
dos2unix backup-mysql.sh


# แบบ unzip ก่อน

gunzip backup.sql.gz
mysql apache < backup.sql
gunzip ./backup/backup.sql.gz
# แบบ pipe ไม่ต้อง unzip ก่อน
gunzip < backup.sql.gz | mysql testdb
