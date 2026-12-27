# Lab 10 : Migration, import/export et projet complet

## Objectif
Apprendre à déplacer les données d'une base de développement (universite_dev) vers une base de production (universite_prod) avec les outils MySQL.

## Ce que nous avons fait
Nous avons créé les deux bases et ajouté des données d'exemple. Ensuite, nous avons transféré les données avec mysqldump, mysqlpump, des fichiers CSV, MySQL Shell et Workbench. Enfin, nous avons synchronisé les inscriptions récentes et automatisé la migration avec un script.

## Fichiers
- universite_dev_full.sql : dump complet
- schema_dev.sql : structure seule
- data_etudiants.sql : données de la table ETUDIANT
- universite_dev_pump.sql : export mysqlpump
- inscriptions.csv : export CSV
- recent_ins.sql : inscriptions récentes
- migrate.sh : script d'automatisation

## Captures d'écran

### Contenu du fichier SQL exporté
![Contenu du fichier SQL](captures/01_contenu_sql.png)

### Étape 2 : export et import avec mysqldump
![Étape 2 : export et import avec mysqldump](captures/02_dump_et_import.png)

### Étape 2 : universite_prod après l'import
![Étape 2 : universite_prod après l'import](captures/02_resultat_prod.png)

### Étape 4 : export avec mysqlpump
![Étape 4 : export avec mysqlpump](captures/04_mysqlpump.png)

### Étape 4 : résultat après l'import
![Étape 4 : résultat après l'import](captures/04_resultat_prod.png)

### Étape 5 : export et import CSV
![Étape 5 : export et import CSV](captures/05_csv.png)

### Étape 6 : MySQL Shell
![Étape 6 : MySQL Shell](captures/06_mysql_shell.png)

### Étape 7 : Migration Wizard
![Étape 7 : Migration Wizard](captures/07_workbench.png)

### Étape 7 : résultat
![Étape 7 : résultat](captures/07_resultat_prod.png)

### Étape 8 : synchronisation
![Étape 8 : synchronisation](captures/08_synchronisation.png)

### Étape 9 : exécution de migrate.sh
![Étape 9 : exécution de migrate.sh](captures/09_script.png)

## Différence entre les méthodes
- **mysqldump** : simple et fiable, le fichier SQL est lisible. Il est lent sur les grandes bases.
- **mysqlpump** : exporte en parallèle, donc plus vite sur plusieurs tables. Il est déprécié.
- **MySQL Shell** : exporte et importe en parallèle, très rapide. Il faut un outil et une configuration en plus.
- **Workbench** : facile grâce à l'interface graphique. Il est difficile à automatiser.

## Conclusion
Ce lab nous a permis de découvrir plusieurs méthodes de migration. mysqldump est la plus simple, MySQL Shell est rapide et Workbench est facile grâce à son interface. Avant chaque import, il faut vérifier la base ciblée pour éviter de perdre des données.
