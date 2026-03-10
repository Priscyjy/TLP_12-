create database login
default charset utf8
default collate utf8_general_ci;

use login; 
create table login_usuario(
id_user int auto_increment not null primary key,
nome varchar(100) not null,
email varchar (120) not null unique,
palavra_passe varchar(20) not null,
data_criacao timestamp default current_timestamp, 
ativo boolean default true,
tentativas_login int default 0,
ultimo_login timestamp null,
CHECK (email LIKE '%@%.%'),
CHECK (LENGTH(nome) >= 3),
CHECK (LENGTH(palavra_passe) >= 6)
);


INSERT INTO login_usuario (id_user, nome, email, palavra_passe)
VALUES ( default, 'Priscila Jose', 'priscila@email.com', 'passe123'),
(default, 'Celeste José','celeste@gmail.com', 'passe321');

SELECT email
FROM login_usuario
WHERE email = 'priscila@email.com';

UPDATE login_usuario
SET tentativas_login = tentativas_login + 1
WHERE email = 'priscila@email.com';

UPDATE login_usuario
SET ativo = FALSE
WHERE tentativas_login >= 5;

UPDATE login_usuario
SET ultimo_login = CURRENT_TIMESTAMP,
tentativas_login = 0
WHERE email = 'priscila@email.com';

SELECT * FROM login_usuario
WHERE email NOT LIKE '%@%.%';
describe login_usuario;

SELECT * FROM login_usuario
WHERE ativo = FALSE;

SELECT *
FROM login_usuario
WHERE ultimo_login IS NULL;
select * from login_usuario;


 

