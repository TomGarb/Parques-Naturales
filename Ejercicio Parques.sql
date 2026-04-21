/*1)Informar los datos de los parques que son compartidos 
por más de una comunidad indicando en cuantas áreas están divididos. */
select *
from pn
where codpn not in
(select codpn
from CAPN
group by Codpn
having count(Codpn)=
(select min(Cant)
from
(select count(Codpn) "Cant"
from CAPN
group by Codpn) a));

+-------+--------------+------+
| CodPN | nombre       | Fdec |
+-------+--------------+------+
|   520 | Nahuel Huapi | 1934 |
|   537 | El Leoncito  | 2002 |
+-------+--------------+------+

/*2)Informar el nombre del proyecto de investigación cuyo presupuesto 
supera el promedio de presupuestos designados a investigación. */
select nombre
from proyecto
where presupuesto >
(select avg(presupuesto) "promedio"
from proyecto);

+-----------+
| nombre    |
+-----------+
| Missisipi |
+-----------+

/*3) Informar los datos de los parques que reciben la menor cantidad de visitantes. */
select * 
from pn
where codpn in
(select codpn
from pnper
group by codpn
having count(codp)=
(select min(cant)
from
(select count(codp) "cant"
from pnper
group by codpn) a));

+-------+------------+------+
| CodPN | nombre     | Fdec |
+-------+------------+------+
|   529 | Monte Leon | 2004 |
|   539 | Copo       | 1998 |
+-------+------------+------+

/*4)informar por especie la cantidad de especies diferentes que le sirven de 
alimento siempre que se alimenten tanto de animal como vegetal. */

select Dvul "Nombre",count(codespc) "Cantidad"
from come as c, animal as a,esp as e
where c.codesp=a.codesp
and e.codesp=a.codesp
and c.codesp=e.codesp
and alim="omnivoro"
group by c.codesp;

+------------+----------+
| Nombre     | Cantidad |
+------------+----------+
| Hipopotamo |        2 |
| Zorro Rojo |        5 |
+------------+----------+

/*5)Informar las áreas que tiene la menor cantidad de minerales, 
identificando el parque y la comunidad a la que pertenece. */
select a.nombre "Nombre_Area",c.codca"Codigo_CA",p.nombre "Nombre_Parque"
from pn as p,ca as c,area as a,capn as ca
where p.codPn=a.codpn
and ca.codca=c.codca
and ca.codpn=p.codpn
and codarea in
(select codarea
from armi
group by codarea
having count(codmin) =
(select min(cant)
from
(select count(codmin) "cant"
from ArMi
group by codarea) a));

+--------------+-----------+------------------------+
| Nombre_Area  | Codigo_CA | Nombre_Parque          |
+--------------+-----------+------------------------+
| Mario Spears |       262 | Nahuel Huapi           |
| Mario Spears |       261 | Nahuel Huapi           |
| 51           |       257 | Iguazu                 |
| Oeste        |       259 | Tierra del Fuego       |
| Pham         |       253 | Baritu                 |
| Valla        |       253 | Baritu                 |
| Este         |       252 | Calilegua              |
| Landry       |       269 | Sierra de las Quijadas |
| Rapace       |       269 | Sierra de las Quijadas |
| Di Bella     |       263 | Monte Leon             |
| Auditore     |       254 | Islas de Santa Fe      |
| Kenway       |       254 | Islas de Santa Fe      |
| Llorente     |       254 | Islas de Santa Fe      |
| Inzaghi      |       262 | Laguna Blanca          |
| Lavigne      |       250 | El Palmar              |
+--------------+-----------+------------------------+

/*6)Mostrar el número de visitantes alojados en el alojamiento con una capacidad superior al 
promedio de visitantes que puede alijar y que ofrezcan excursiones SOLAMENTE a pie. */
select nombre,capacidad
from aloja
where capacidad >
(select avg(capacidad) "Promedio"
from aloja)
and codalo=
(select distinct codalo
from excurcion
where vehiculo=0
and codalo not in
(select codalo
from excurcion
where vehiculo=1));
+--------------------+-----------+
| nombre             | capacidad |
+--------------------+-----------+
| Marinero Solitario |       450 |
+--------------------+-----------+

/*7)Mostrar las comunidades que administran más de un parque y estos tiene la misma 
cantidad de personal en gestión y vigilancia. */

select *
from ca as c,capn as ca
where  ca.codca=c.codca
and codpn not in
(select codpn
from CAPN
group by Codpn
having count(Codpn)=
(select min(Cant)
from
(select count(Codpn) "Cant"
from CAPN
group by Codpn) a))
and codpn in
(select a.codpn
from
(select codpn,count(codvig) "Cant"
from vigilancia as v,pnper as p,personal as pe
where v.codper=pe.codper
and pe.codp=p.codp
group by codpn) a,
(select codpn,count(codg)
from gestion as g,pnper as p,personal as pe
where g.codper=pe.codper
and pe.codp=p.codp
group by codpn) b
where a.codpn=b.codpn);

+-------+-----------------+---------+-------+-------+
| CodCA | OrgResp         | CodCAPN | CodCA | CodPN |
+-------+-----------------+---------+-------+-------+
|   266 | Sergio Uniac    |      30 |   266 |   537 |
|   256 | Gustavo Valdes  |      31 |   256 |   537 |
+-------+-----------------+---------+-------+-------+

/*8)En el dia de la fecha ingresa a la comunidad que tiene un solo parque a cargo dos miembros de la especie animal "Hydrochoerus hydrochaeris"
mas conocido como "Carpincho",se desconoce si ya hay ejemplares de este estilo.
Se alimenta entre otras cosas de plantas acuaticas,por esa razon se debe buscar dentro del parque el area que cuente con esta especie,
sino se debe incorporar para favorecer el bienestar del nuevo integrante del parque.
La especie viene acompañada de personal especializado en su cuidado.
Sus datos son Juan Manuel Valdez, doc.:32346789, domiciliado en Barragan 1245 Merlo Pcia. De Bs. As.
 Por el momento se conocen estos datos,el resto de la informacion quedara a la espera de ser completada*/
 
set @comunidad=(select codca
from capn
group by codca
having count(codca)=
(select min(cant)
from
(select count(codca) "cant"
from capn
group by codca) a)
limit 1);
+------------+
| @comunidad |
+------------+
|        250 |
+------------+

select count(*)
from esp
where dvul="Carpincho"; 

+----------+
| count(*) |
+----------+
|        0 |
+----------+

set @codigo=(select max(codesp)+1
from esp);

+---------+
| @codigo |
+---------+
|      58 |
+---------+

insert into esp
values(@codigo,"Hydrochoerus hydrochaeris","Carpincho",2);

+--------+---------------------------+-----------+------+
| CodEsp | Dcien                     | Dvul      | Cant |
+--------+---------------------------+-----------+------+
|     58 | Hydrochoerus hydrochaeris | Carpincho |    2 |
+--------+---------------------------+-----------+------+

set @coda=(select max(coda)+1
from animal);

+-------+
| @coda |
+-------+
|  2010 |
+-------+

insert into animal
values(@coda,"Herbivoro",null,@codigo); /*los datos nulos son asi por la falta de informacion*/

+------+-----------+-------+--------+
| CodA | Alim      | Pcelo | CodEsp |
+------+-----------+-------+--------+
| 2010 | Herbivoro | NULL  |     58 |
+------+-----------+-------+--------+



set @alim=(select codesp
 from esp
 where dvul="nenufar");
 
+-------+
| @alim |
+-------+
|    57 |
+-------+

insert into come
values (@codigo,@alim);

+--------+---------+
| CodEsp | CodEspC |
+--------+---------+
|     58 |      57 |
+--------+---------+

set @alim=(select codvegetal
from vegetal
where codesp=@alim);
 
 +-------+
| @alim |
+-------+
|    17 |
+-------+

set @area=(select  codarea
from arve
where codvegetal=@alim
limit 1);

+-------+
| @area |
+-------+
|    54 |
+-------+

set @aran=(select max(codAA)+1
from aran);

+-------+
| @aran |
+-------+
|    95 |
+-------+

insert into aran
values(@aran,@area,@coda);

+-------+---------+------+
| CodAA | CodArea | CodA |
+-------+---------+------+
|    95 |      54 | 2010 |
+-------+---------+------+

set @codigo=(select max(codp)+1
from persona);

+---------+
| @codigo |
+---------+
|    1432 |
+---------+

insert into persona
values(@codigo,"32.346.789","Juan Manuel","Valdez","Barragan 1245 Merlo Pcia. De Bs. As.");

+------+------------+-------------+----------+--------------------------------------+
| CodP | DNI        | nombre      | apellido | domicilio                            |
+------+------------+-------------+----------+--------------------------------------+
| 1432 | 32.346.789 | Juan Manuel | Valdez   | Barragan 1245 Merlo Pcia. De Bs. As. |
+------+------------+-------------+----------+--------------------------------------+

set @parque=(select codpn
from area
where codarea=@area);

+---------+
| @parque |
+---------+
|     534 |
+---------+

set @pp=(select max(codpp)+1
from pnper);

+------+
| @pp  |
+------+
|   74 |
+------+

insert into pnper
values(@pp,@parque,@codigo);

+-------+-------+------+
| CodPP | codPN | codP |
+-------+-------+------+
|    74 |   534 | 1432 |
+-------+-------+------+

set @personal=(select max(codper)+1
from personal);

+-----------+
| @personal |
+-----------+
|        35 |
+-----------+

insert into personal
values(@personal,null,null,null,null,@codigo);/*los datos nulos son asi por la falta de informacion*/

+--------+---------+------+---------+--------+------+
| CodPer | NSegSoc | Tel  | TipoTel | Sueldo | CodP |
+--------+---------+------+---------+--------+------+
|     35 |    NULL | NULL | NULL    |   NULL | 1432 |
+--------+---------+------+---------+--------+------+

set @codigo=(select max(codcon)+1
from conserva);

+---------+
| @codigo |
+---------+
|      91 |
+---------+

insert into conserva
values(@codigo,@area,null,@personal);/*los datos nulos son asi por la falta de informacion*/
+--------+---------+--------------+--------+
| CodCon | CodArea | Especialidad | CodPer |
+--------+---------+--------------+--------+
|     91 |      54 | NULL         |     35 |
+--------+---------+--------------+--------+