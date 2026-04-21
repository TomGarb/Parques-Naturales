create database Parques;
use Parques;

/*Tabla Comunidad Autonoma*/
create table CA(
CodCA int auto_increment,
OrgResp varchar(40),
constraint PK_CA primary key(CodCA)
);

/*Tabla Parque Nacional*/
create table PN(
CodPN int auto_increment,
nombre varchar(50),
Fdec int,
constraint PK_PN primary key(CodPN)
);

/*Tabla Comunidad Autonoma Parque Nacional*/
create table CAPN(
CodCAPN int auto_increment,
CodCA int,
CodPN int,
constraint PK_CAPN primary key(CodCAPN),
constraint FK_Funcion_Comunidad foreign key(CodCA) references CA(CodCA),
constraint FK_Funcion_Nacional foreign key(CodPN) references PN(CodPN)
);


/*Tabla Area*/
create table Area(
CodArea int auto_increment,
nombre varchar(40),
ext varchar(20),
CodPN int,
constraint PK_Area primary key(CodArea),
constraint FK_Funcion_Parque foreign key(CodPN) references PN(CodPN)
);

/*Tabla Especie*/
create table Esp(
CodEsp int auto_increment,
Dcien varchar(40),
Dvul varchar(40),
Cant int,
constraint PK_Esp primary key(CodEsp)
);

/*Tabla Come*/
create table Come(
CodEsp int,
CodEspC int,
constraint PK_Come primary key(CodEsp,CodEspC),
constraint FK_Funcion_Espc foreign key(CodEsp) references Esp(CodEsp),
constraint FK_Funcion_Especie foreign key (CodEspc) references Esp(CodEsp)
);


/*Tabla Mineral*/
create table Mine(
CodMin int auto_increment,
Rocas boolean,
CodEsp int,
constraint PK_Min primary key(CodMin),
constraint FK_Funcion_Esp foreign key(CodEsp) references Esp(CodEsp)
);


/*Tabla Animal*/
create table Animal(
CodA int auto_increment,
Alim varchar(15),
Pcelo varchar(20),
CodEsp int,
constraint PK_Animal primary key(CodA),
constraint FK_Funcion_Esp1 foreign key(CodEsp) references Esp(CodEsp) 
);


/*Tabla Vegetal*/
create table Vegetal(
CodVegetal int auto_increment,
Floracion boolean,
FFlora varchar(20),
CodEsp int,
constraint PK_Vegetal primary key(CodVegetal),
constraint FK_Funcion_Esp2 foreign key(CodEsp) references Esp(CodEsp)
);

/*Tabla Area Mineral*/
create table ArMi(
CodMa int auto_increment,
CodArea int,
CodMin int,
constraint PK_CodMa primary key(CodMa),
constraint FK_Funcion_CodArea foreign key(CodArea) references Area(CodArea),
constraint FK_Funcion_CodMin foreign key(CodMin) references Mine(CodMin)
);


/*Tabla Area Animal*/
create table ArAn(
CodAA int auto_increment,
CodArea int,
CodA int,
constraint PK_CodAA primary key(CodAA),
constraint FK_Funcion_CodArea1 foreign key(CodArea) references Area(CodArea),
constraint FK_Funcion_Animal foreign key(CodA) references Animal(CodA)
);

/*Tabla Area vegetal*/
create table ArVe(
CodVA int auto_increment,
CodArea int,
CodVegetal int,
constraint PK_CodVA primary key(CodVA),
constraint FK_Funcion_Area2 foreign key(CodArea) references Area(CodArea),
constraint FK_Funcion_Vegetal foreign key(CodVegetal) references Vegetal(CodVegetal)
);

/*Tabla persona*/
create table persona(
CodP int auto_increment,
DNI varchar(13),
nombre varchar(20),
apellido varchar(20),
domicilio varchar(40),
constraint PK_persona primary key(CodP)
);

/*Tabla persona parque */
create table PNper(
CodPP int auto_increment,
codPN int,
codP int,
constraint PK_PNper primary key(CodPP),
constraint FK_Funcion_PN5 foreign key(CodPN) references PN(CodPN),
constraint FK_Funcion_personax foreign key(CodP) references persona(CodP)
);

/*Tabla Visitantes*/
create table visita(
CodVisita int auto_increment,
Profesion varchar(40),
CodP int,
constraint PK_Visita primary key(CodVisita),
constraint FK_Funcion_CodP foreign key(CodP) references persona(CodP)
);

/*Tabla Alojamiento*/
create table Aloja(
CodAlo int auto_increment,
Categoria varchar(15),
Capacidad int,
nombre varchar(20),
constraint PK_Aloja primary key(CodAlo)
);

/*Tabla Visita Alojamiento*/
create table VisAlo(
CodViAl int auto_increment,
CodVisita int,
CodAlo int,
constraint PK_VisAlo primary key(CodVial),
constraint FK_Funcion_Visita foreign key(CodVisita) references Visita(CodVisita),
constraint FK_Funcion_Aloja foreign key(CodAlo) references Aloja(CodAlo)
);

/*tabla Excurcion*/
create table excurcion(
CodExc int auto_increment,
Vehiculo boolean,
Dia date,
Hora time,
CodAlo int,
constraint PK_excurcion primary key(CodExc),
constraint FK_Funcion_Aloja56 foreign key(CodAlo) references Aloja(Codalo)
);

/*Tabla Personal*/
create table Personal(
CodPer int auto_increment,
NSegSoc int,
Tel int,
TipoTel Varchar(20),
Sueldo int,
CodP int,
constraint PK_Personal primary key(CodPer),
constraint FK_Funcion_persona foreign key(CodP) references persona(CodP)
);
/*Tabla Proyecto*/
create table Proyecto(
CodProyecto int auto_increment,
nombre varchar(20),
Presupuesto int,
Pereal varchar(10),
constraint PK_Proyecto primary key(CodProyecto)
);

/*Tabla Entrada*/
create table Entrada(
CodEnt int auto_increment,
nombre varchar(40),
constraint PK_Entrada primary key(CodEnt)
);

/*Tabla Gestion*/
create table Gestion(
CodG int auto_increment,
CodEnt int,
CodPer int,
constraint PK_Gestion primary key(CodG),
constraint FK_Funcion_Entrada foreign key(CodEnt) references Entrada(CodEnt),
constraint FK_Funcion_Personal foreign key(CodPer) references Personal(CodPer)
);

/*Tabla Vigilancia*/
Create table Vigilancia(
CodVig int auto_increment,
CodArea int,
TipoV Varchar(20),
matricula varchar(15),
CodPer int,
constraint PK_Vigilancia primary key(CodVig),
constraint FK_Funcion_Area foreign key(CodArea) references Area(CodArea),
constraint FK_Funcion_Personal1 foreign key(CodPer) references Personal(CodPer) 
);

/*Tabla Conserva*/
create table Conserva(
CodCon int auto_increment,
CodArea int,
Especialidad Varchar(40),
CodPer int,
constraint PK_Conserva primary key (CodCon),
constraint FK_Funcion_Area4 foreign key(CodArea) references Area(CodArea),
constraint FK_Funcion_Personal2 foreign key(CodPer) references Personal(CodPer)
);

/*Tabla Investigador*/
create table Invest(
CodInv int auto_increment,
CodProyecto int,
CodPer int,
constraint PK_Invest Primary key(CodInv),
constraint FK_Funcion_Proyecto foreign key(CodProyecto) references Proyecto(CodProyecto),
constraint FK_Funcion_Personal3 foreign key(CodPer) references Personal(CodPer)
);