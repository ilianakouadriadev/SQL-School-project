USE BDD_Cleardata;

#------------------------------------------------------------
# Création des comptes utilisateurs
#------------------------------------------------------------
DROP USER IF EXISTS 'chef_agence'@'%';
DROP USER IF EXISTS 'agent_administratif'@'%';
DROP USER IF EXISTS 'agent_technique'@'%';
 
# Création du compte chef d'agence qui a tous les droits
Create user if not exists chef_agence Identified by 'user';
GRANT ALL privileges ON BDD_Cleardata.* TO chef_agence;

# Création du compte pour les agents administratifs
Create user if not exists agent_administratif identified by 'admin';
Grant select on Releves to agent_administratif;
Grant select on Gaz to agent_administratif;
Grant select, insert on Rapports to agent_administratif;

# Création du compte pour les agents techniques
Create user if not exists agent_technique identified by 'tech';
Grant select, update, insert on Capteurs to agent_technique;
Grant select, insert, delete on Releves to agent_technique;
Grant select on Gaz to agent_technique;
