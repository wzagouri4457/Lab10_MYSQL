#!/bin/bash
set -e
export PATH="$PATH:/c/Program Files/MySQL/MySQL Server 8.0/bin"
# Dump complet
mysqldump -u root -p"$MYSQL_PWD" --single-transaction universite_dev > dump.sql
# Import en prod
mysql -u root -p"$MYSQL_PWD" universite_prod < dump.sql
# Sauvegarde CSV des inscriptions
CSV="C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/ins_$(date +%Y%m%d_%H%M%S).csv"
mysql -u root -p"$MYSQL_PWD" -e "
  SELECT * INTO OUTFILE '$CSV' FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '\"' LINES TERMINATED BY '\n' FROM universite_dev.INSCRIPTION;
"
echo "Migration et export CSV terminés."