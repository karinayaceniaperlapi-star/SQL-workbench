use Geografia_bd;

Create table localidades
(id_localidad int primary key,
nombre varchar (50) not null,
poblacion int not null,
n_provincia int not null,
constraint ck_id_localidad check (id_localidad between 1 and 9000),
constraint ck_poblacion check (poblacion between 1 and 10000000),
constraint uq_localidades unique (nombre, n_provincia));

Create table comunidades
(id_comunidad int primary key,
nombre varchar(30) not null unique,
id_capital int not null unique,
constraint ck_comunidad check (id_comunidad between 1 and 19),
constraint FK_Capital_Comunidad foreign key (id_capital)
				 references localidades(id_localidad) on update cascade);
                

	
Create table  Provincias
(n_provincia int primary key,
nombre varchar(30) not null unique,
superficie int not null,
id_capital int not null unique,
id_comunidad int not null, 
constraint ck_n_provincia check (n_provincia between 1 and 52),
constraint superficie check ( superficie between 1 and 150000),
constraint Fk_capital_provincia foreign key (id_capital)
references localidades (id_localidad) on update cascade,
constraint Fk_comunidades_provincia foreign key (id_comunidad)
references Comunidades(id_comunidad) on update cascade);

alter table Localidades
add constraint FK_Provincia_Localidad foreign key(n_provincia)
		references Provincias(n_provincia) on update cascade;