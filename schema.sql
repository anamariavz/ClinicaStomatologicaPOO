drop table asistent;
drop table pacient;
drop table programare;
drop table medic;
drop table consultatie;
drop table radiografie;
drop table tehnician;
drop table proteze;
drop table tratament;
drop table utilizare_material;
drop table material_dentar;

create table asistent
(CNP_Asistent VARCHAR2(13) not null constraint pk_asistent primary key,
 constraint CNP_13 check(length(CNP_Asistent)=13),
 constraint CNP1 check(substr(CNP_Asistent,1,1) in ('1','2','5','6') and
                       substr(CNP_Asistent,4,2) between '01' and '12' and
                       substr(CNP_Asistent,6,2) between '01' and '31'),
 Nume VARCHAR2(20)not null,
 Prenume VARCHAR2(50) not null
);

create table pacient
(CNP_Pacient VARCHAR2(13) not null constraint pk_pacient primary key,
 constraint CNP_13p check(length(CNP_Pacient)=13),
 constraint CNP1p check(substr(CNP_Pacient,1,1) in ('1','2','5','6') and
                        substr(CNP_Pacient,4,2) between '01' and '12' and
                        substr(CNP_Pacient,6,2) between '01' and '31'),
 Nume VARCHAR2(20) not null,
 Prenume VARCHAR2(50) not null,
 Telefon VARCHAR2(10) constraint tf_mobil check(Telefon like '07%')
);

create table medic
(CNP_Medic VARCHAR2(13) not null constraint pk_medic primary key,
 constraint CNP_13m check(length(CNP_Medic)=13),
 constraint CNP1m check(substr(CNP_Medic,1,1) in ('1','2','5','6') and
                        substr(CNP_Medic,4,2) between '01' and '12' and
                        substr(CNP_Medic,6,2) between '01' and '31'),
 Nume VARCHAR2(20) not null,
 Prenume VARCHAR2(50) not null
);

create table programare
(Data_Programare DATE not null,
 Ora_Programare VARCHAR2(5) not null,
 CNP_Pacient VARCHAR2(13),
 CNP_Asistent VARCHAR2(13),
 CNP_Medic VARCHAR2(13),
 constraint fk_CNP_Pacient foreign key (CNP_Pacient) references pacient(CNP_Pacient) on delete cascade,
 constraint fk_CNP_Asistent foreign key (CNP_Asistent) references asistent(CNP_Asistent) on delete cascade,
 constraint fk_CNP_Medic foreign key (CNP_Medic) references medic(CNP_Medic) on delete cascade,
 Status CHAR(10) check (Status in ('anulat', 'confirmat'))
);

create table consultatie
(Cod_Consultatie NUMBER(4) not null constraint pk_Cod_Consultatie primary key,
 Data_Consultatie DATE not null,
 Diagnostic VARCHAR2(60),
 CNP_Medic VARCHAR2(13),
 constraint fk_CNP_Medic_consultatie foreign key (CNP_Medic) references medic(CNP_Medic) on delete cascade,
 Tip_Consultatie CHAR(10) check (Tip_Consultatie in ('initiala', 'ulterioara'))
);

create table radiografie
(Cod_Radiografie NUMBER(4) not null constraint pk_Cod_Radiografie primary key,
 Data_Radiografie date,
 Cod_Consultatie NUMBER(4),
 constraint fk_Cod_Consultatie foreign key (Cod_Consultatie) references consultatie(Cod_Consultatie) on delete cascade
);

create table tehnician
(CNP_Tehnician VARCHAR2(13) not null constraint pk_tehnician primary key,
 Nume VARCHAR2(20) not null,
 Prenume VARCHAR2(50) not null
);

create table proteze
(Tip_Proteza VARCHAR2(30),
 CNP_Tehnician VARCHAR2(13) not null,
 Cod_Consultatie NUMBER(4),
 constraint fk_CNP_Tehnician_proteze foreign key (CNP_Tehnician) references tehnician(CNP_Tehnician),
 constraint fk_Cod_Consultatie_proteze foreign key (Cod_Consultatie) references consultatie(Cod_Consultatie)
);

create table tratament
(Cod_Tratament NUMBER(4) not null constraint pk_tratament primary key,
 Cod_Consultatie NUMBER(4) not null,
 constraint fk_Cod_Consultatie_tratament foreign key (Cod_Consultatie) references consultatie(Cod_Consultatie) on delete cascade,
 Status VARCHAR2(15) check (Status in ('in_desfasurare', 'terminat')),
 Tip_Tratament VARCHAR2(60),
 Cost_Tratament NUMBER(6),
 Durata_Tratament NUMBER(3)
);

create table material_dentar
(Cod_Material NUMBER(4) not null constraint pk_material_dentar primary key,
 Nume_Material VARCHAR2(50) not null
);

create table utilizare_material
(Cod_Tratament NUMBER(4)not null,
 Cod_Material NUMBER(4)not null,
 constraint fk_Cod_Tratament foreign key (Cod_Tratament) references tratament(Cod_Tratament),
 constraint fk_Cos_Material foreign key (Cod_Material) references material_dentar(Cod_Material),
 Cantitate_Folosita VARCHAR2(10)
);


alter table proteze
    drop constraint fk_Cod_Consultatie_proteze;

alter table proteze
    add constraint fk_Cod_Consultatie_proteze
        foreign key (Cod_Consultatie) references consultatie(Cod_Consultatie)
            on delete cascade;


alter table utilizare_material
    drop constraint fk_Cod_Tratament;

alter table utilizare_material
    add constraint fk_Cod_Tratament
        foreign key (Cod_Tratament) references tratament(Cod_Tratament)
            on delete cascade;


insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('1680223159756', 'SERBANESCU', 'MARIAN', '0740573221');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('1851104299184', 'TIMOFTE', 'ADRIAN', '0710753744');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('1961211240996', 'APOSTOL', 'ȘTEFAN', '0760720545');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('2900611475292', 'MOCANU', 'LUCICA', '0740252123');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('6061116100719', 'MĂRGINEANU', 'FLORINA', '0718801449');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('2550824081526', 'CROITORU', 'ANDRA', '0763954843');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('2590208372108', 'BOROEANU', 'MIRUNA', '0730691332');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('5160720218204', 'BURUIANA', 'IONEL', '0783213992');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('2550801347242', 'ISCU', 'MADALINA', '0769351200');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('6130302073796', 'BALTA', 'ANIȘOARA', '0710079479');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('2450719489535', 'IOAN', 'FLORICA', '0769175682');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('5130124488723', 'ION', 'MARIAN', '0798898117');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('2750728058358', 'TRIFAN', 'IOANA', '0777322643');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('2860701270661', 'TUDORACHE', 'DUMITRA', '0721699534');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('1820130340409', 'BUCSA', 'MIHAI-ALIN', '0732941679');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('2690522419905', 'ANGHEL', 'NICULINA', '0786462081');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('1490511260068', 'ȘERBAN', 'MARIA', '0739383361');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('6150117372515', 'MIHALCEA', 'EMILIA', '0778778839');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('2560602222583', 'URECHE', 'VALERIA', '0777847034');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('5210409287901', 'MIHAI', 'ALIN', '0787786024');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('2410813049806', 'DOBRESCU', 'DUMITRA', '0749425316');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('6140616391347', 'SIMIONESCU', 'VIORICA', '0741967282');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('2520626279441', 'BUZEA', 'CARMEN', '0729185892');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('1481211067416', 'BUSUIOC', 'DANUT', '0781218620');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('1531216432888', 'BALAN', 'IONUȚ', '0787552517');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('5190429280632', 'IONESCU', 'COSMIN', '0775155297');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('2540315166811', 'NICOCESCU', 'MIRELA', '0796782271');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('5121009378083', 'DEMIR', 'PETRU', '0799245139');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('2930527256455', 'ILIE', 'MAGDA', '0728032693');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('2790520462975', 'MÂNZALĂ', 'IOANA', '0719783642');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('6010224324382', 'CIPRIAN', 'MARIANA', '0724472209');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('6140129464054', 'NISTOR', 'ELENA', '0716453604');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('2450824027655', 'DOBRE', 'VIORICA', '0756770709');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('1990804122573', 'BOLDEANU', 'SANDU', '0729261191');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('2461017307362', 'SOLDAN', 'NICOLETA', '0799328805');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('1730701050078', 'TEODORESCU', 'IONIȚĂ', '0779601763');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('1970929035054', 'POPA', 'IANCU', '0749523642');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('2411114328519', 'MARCU', 'GICA', '0776905910');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('2810327148055', 'TURTOI', 'LAURA', '0739256509');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('1460519050111', 'ANDREI', 'DUMITRU', '0720163574');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('1910512234951', 'VLAICU', 'IONEL', '0772642279');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('1830427403008', 'COLNICEANU', 'VASILE', '0792396565');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('5000729025505', 'OANCEA', 'VLADIMIR', '0765227043');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('6071205438573', 'CIRIMPEI', 'DOINA', '0718249763');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('2571028296196', 'MOSOR', 'CRISTINA', '0726189055');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('5100921310083', 'VLAD', 'GABRIEL', '0717025203');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('2820504466676', 'CONACHE', 'TEODORA', '0764508110');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('2710230347969', 'RAICU', 'GEORGIANA', '0711033182');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('2930526152654', 'SÂRBU', 'VICTORIA', '0731346489');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('1940323398408', 'OANCEA', 'ION', '0754995476');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('2951228067175', 'NEGOIȚĂ', 'ADELINA', '0785344903');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('5171206375642', 'IOANIDES', 'ALEXANDRU', '0714914477');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('6150806200918', 'BALABAN', 'ANDREEA', '0743966729');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('2890103428439', 'BONEF', 'IULIA', '0741530431');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('6191222302883', 'SULTAN', 'CRISTINA', '0730419868');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('2580811015607', 'RĂDUȚOI', 'VASILICA', '0751046596');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('6080409022664', 'LUNGEANU', 'GEORGETA', '0712825088');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('5100527453079', 'CREMENEA', 'SILVIU', '0717146704');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('2781112260806', 'TĂNASE', 'VICTORIȚA', '0757776358');
insert into pacient (CNP_Pacient, Nume, Prenume, Telefon) values ('2521220362521', 'GHIORGHITA', 'GEORGETA', '0748072145');


commit;


-- asistent

insert into asistent (CNP_Asistent, Nume, Prenume) values ('2990326047985', 'ALEXANDRU', 'ANA - MARIA');
insert into asistent (CNP_Asistent, Nume, Prenume) values ('2741110365132', 'STROE', 'MARIA');
insert into asistent (CNP_Asistent, Nume, Prenume) values ('2840208187833', 'MUȘAT', 'JULIETA');
insert into asistent (CNP_Asistent, Nume, Prenume) values ('1870231155913', 'TOMAȘ', 'BOGDAN');
insert into asistent (CNP_Asistent, Nume, Prenume) values ('1991119350398', 'ISTODOR', 'IONUȚ');
insert into asistent (CNP_Asistent, Nume, Prenume) values ('2880427273556', 'LAZĂR', 'LUMINITA');

commit;

-- medic

insert into medic (CNP_Medic, Nume, Prenume) values ('1740101023546', 'MATEI', 'GABRIEL');
insert into medic (CNP_Medic, Nume, Prenume) values ('2860220120255', 'STAN', 'NICOLETA');
insert into medic (CNP_Medic, Nume, Prenume) values ('1860627390964', 'DICIEANU', 'LIVIU');
insert into medic (CNP_Medic, Nume, Prenume) values ('1961027099734', 'DOGARU', 'CIPRIAN');
insert into medic (CNP_Medic, Nume, Prenume) values ('2910626129376', 'ISTRATE', 'SILVIA');
insert into medic (CNP_Medic, Nume, Prenume) values ('1701011149984', 'PUIA', 'DRAGOȘ IONUȚ');
insert into medic (CNP_Medic, Nume, Prenume) values ('2720714284849', 'ȘTEFAN', 'GEANINA');

commit;

-- tehnician

insert into tehnician (CNP_Tehnician, Nume, Prenume) values ('2950620056983', 'CALIN', 'ELENA');
insert into tehnician (CNP_Tehnician, Nume, Prenume) values ('2720520066536', 'STANCIU', 'NICOLETA');
insert into tehnician (CNP_Tehnician, Nume, Prenume) values ('1800103023467', 'ȘAGAU', 'AURELIAN');
insert into tehnician (CNP_Tehnician, Nume, Prenume) values ('1950313207469', 'DINCĂ', 'ALIN - DANIEL');
insert into tehnician (CNP_Tehnician, Nume, Prenume) values ('2951112293744', 'COCHIRLEANU', 'ANTONIA');
insert into tehnician (CNP_Tehnician, Nume, Prenume) values ('1720707153395', 'MOISE', 'MIHAI');
insert into tehnician (CNP_Tehnician, Nume, Prenume) values ('2761119098701', 'ION', 'RODICA');
insert into tehnician (CNP_Tehnician, Nume, Prenume) values ('1880730335515', 'CIREASA', 'LAURENȚIU');
insert into tehnician (CNP_Tehnician, Nume, Prenume) values ('2840901440741', 'IRIMIA', 'ELENA RALUCA');
insert into tehnician (CNP_Tehnician, Nume, Prenume) values ('1691104025342', 'ENACHE', 'DANUT');

commit;

-- programare

insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('15-01-2019', 'dd-mm-yyyy'), '13:00', '2450719489535', '2990326047985', '2860220120255', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('16-01-2019', 'dd-mm-yyyy'), '9:30', '2520626279441', '2741110365132', '1740101023546', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('08-02-2019', 'dd-mm-yyyy'), '14:30', '1531216432888', '1991119350398', '1961027099734', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('22-02-2019', 'dd-mm-yyyy'), '10:00', '2550824081526', '2840208187833', '1860627390964', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('05-03-2019', 'dd-mm-yyyy'), '15:30', '2461017307362', '1991119350398', '1961027099734', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('07-03-2019', 'dd-mm-yyyy'), '12:00', '2930527256455', '2741110365132', '1860627390964', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('18-04-2019', 'dd-mm-yyyy'), '11:30', '1460519050111', '2990326047985', '2910626129376', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('10-04-2019', 'dd-mm-yyyy'), '9:00', '2550801347242', '2880427273556', '2860220120255', 'anulat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('10-05-2019', 'dd-mm-yyyy'), '13:30', '2520626279441', '2880427273556', '1740101023546', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('13-05-2019', 'dd-mm-yyyy'), '10:30', '2461017307362', '2840208187833', '1961027099734', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('23-07-2019', 'dd-mm-yyyy'), '14:00', '2450719489535', '2990326047985', '2860220120255', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('18-07-2019', 'dd-mm-yyyy'), '11:00', '2550824081526', '2741110365132', '1860627390964', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('14-08-2019', 'dd-mm-yyyy'), '15:00', '2550801347242', '2880427273556', '2860220120255', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('19-08-2019', 'dd-mm-yyyy'), '12:30', '1460519050111', '2990326047985', '2910626129376', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('30-09-2019', 'dd-mm-yyyy'), '16:00', '1531216432888', '2880427273556', '1961027099734', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('11-10-2019', 'dd-mm-yyyy'), '9:30', '2450719489535', '2741110365132', '2860220120255', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('12-11-2019', 'dd-mm-yyyy'), '14:30', '2520626279441', '2990326047985', '1740101023546', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('25-11-2019', 'dd-mm-yyyy'), '11:30', '2930527256455', '2880427273556', '1860627390964', 'anulat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('06-12-2019', 'dd-mm-yyyy'), '10:00', '2860701270661', '2880427273556', '1701011149984', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('20-12-2019', 'dd-mm-yyyy'), '12:00', '2550801347242', '2990326047985', '2860220120255', 'confirmat');


insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('05-01-2021', 'dd-mm-yyyy'), '9:00', '5121009378083', '2741110365132', '1961027099734', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('14-01-2021', 'dd-mm-yyyy'), '13:00', '2690522419905', '2880427273556', '1740101023546', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('26-02-2021', 'dd-mm-yyyy'), '15:30', '2930527256455', '2840208187833', '1860627390964', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('28-02-2021', 'dd-mm-yyyy'), '13:30', '2860701270661', '1991119350398', '1701011149984', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('04-03-2021', 'dd-mm-yyyy'), '14:00', '5100921310083', '2990326047985', '1740101023546', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('12-03-2021', 'dd-mm-yyyy'), '10:30', '2690522419905', '2880427273556', '1740101023546', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('21-04-2021', 'dd-mm-yyyy'), '16:00', '6140129464054', '2741110365132', '2860220120255', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('10-04-2021', 'dd-mm-yyyy'), '11:00', '1961211240996', '2880427273556', '1701011149984', 'anulat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('07-06-2021', 'dd-mm-yyyy'), '15:00', '2550824081526', '1870231155913', '1740101023546', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('08-07-2021', 'dd-mm-yyyy'), '12:30', '2750728058358', '1991119350398', '2720714284849', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('12-07-2021', 'dd-mm-yyyy'), '9:30', '2550824081526', '2840208187833', '1740101023546', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('24-08-2021', 'dd-mm-yyyy'), '13:30', '2750728058358', '2840208187833', '2720714284849', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('29-09-2021', 'dd-mm-yyyy'), '9:00', '5000729025505', '1991119350398', '1860627390964', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('14-09-2021', 'dd-mm-yyyy'), '15:00', '5171206375642', '2741110365132', '1740101023546', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('08-11-2021', 'dd-mm-yyyy'), '10:00', '2690522419905', '1870231155913', '1740101023546', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('17-11-2021', 'dd-mm-yyyy'), '14:00', '2750728058358', '2880427273556', '2720714284849', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('23-12-2021', 'dd-mm-yyyy'), '11:00', '1961211240996', '2990326047985', '1701011149984', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('29-12-2021', 'dd-mm-yyyy'), '12:30', '2930527256455', '2840208187833', '2720714284849', 'confirmat');

insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('09-01-2022', 'dd-mm-yyyy'), '16:00', '2550801347242', '1991119350398', '2860220120255', 'anulat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('17-01-2022', 'dd-mm-yyyy'), '13:00', '5000729025505', '2880427273556', '1860627390964', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('11-02-2022', 'dd-mm-yyyy'), '9:30', '5100527453079', '1991119350398', '2860220120255', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('21-02-2022', 'dd-mm-yyyy'), '15:30', '1961211240996', '2840208187833', '1701011149984', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('14-03-2022', 'dd-mm-yyyy'), '11:30', '2411114328519', '2741110365132', '2910626129376', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('04-03-2022', 'dd-mm-yyyy'), '12:00', '1680223159756', '2880427273556', '2720714284849', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('05-04-2022', 'dd-mm-yyyy'), '10:30', '1680223159756', '1870231155913', '2720714284849', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('19-04-2022', 'dd-mm-yyyy'), '14:30', '5000729025505', '2741110365132', '1860627390964', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('15-05-2022', 'dd-mm-yyyy'), '10:00', '2560602222583', '2990326047985', '2860220120255', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('06-06-2022', 'dd-mm-yyyy'), '9:00', '2411114328519', '2880427273556', '2910626129376', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('14-06-2022', 'dd-mm-yyyy'), '14:00', '1680223159756', '1870231155913', '2720714284849', 'anulat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('20-07-2022', 'dd-mm-yyyy'), '16:00', '2710230347969', '2880427273556', '2720714284849', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('18-07-2022', 'dd-mm-yyyy'), '12:00', '2560602222583', '1991119350398', '2860220120255', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('15-08-2022', 'dd-mm-yyyy'), '11:30', '2550824081526', '2990326047985', '1740101023546', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('28-09-2022', 'dd-mm-yyyy'), '13:30', '2411114328519', '1870231155913', '2910626129376', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('20-09-2022', 'dd-mm-yyyy'), '9:30', '5160720218204', '2880427273556', '1860627390964', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('09-11-2022', 'dd-mm-yyyy'), '15:30', '2571028296196', '1991119350398', '1740101023546', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('15-11-2022', 'dd-mm-yyyy'), '10:30', '2710230347969', '1991119350398', '2720714284849', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('13-12-2022', 'dd-mm-yyyy'), '14:30', '2710230347969', '2840208187833', '2720714284849', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('21-12-2022', 'dd-mm-yyyy'), '9:00', '6130302073796', '2741110365132', '1961027099734', 'confirmat');

insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('10-01-2023', 'dd-mm-yyyy'), '11:00', '1531216432888', '2880427273556', '1961027099734', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('11-01-2023', 'dd-mm-yyyy'), '15:00', '2890103428439', '1870231155913', '2720714284849', 'anulat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('27-02-2023', 'dd-mm-yyyy'), '12:30', '2890103428439', '2990326047985', '2720714284849', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('07-02-2023', 'dd-mm-yyyy'), '10:00', '2571028296196', '1991119350398', '1740101023546', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('03-03-2023', 'dd-mm-yyyy'), '13:00', '2521220362521', '2840208187833', '2720714284849', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('13-03-2023', 'dd-mm-yyyy'), '14:00', '1730701050078', '2741110365132', '1701011149984', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('11-04-2023', 'dd-mm-yyyy'), '16:00', '1730701050078', '2880427273556', '1701011149984', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('19-05-2023', 'dd-mm-yyyy'), '9:30', '2550801347242', '1870231155913', '2860220120255', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('24-04-2023', 'dd-mm-yyyy'), '15:30', '2521220362521', '1991119350398', '2720714284849', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('05-05-2023', 'dd-mm-yyyy'), '11:00', '2450824027655', '1870231155913', '2910626129376', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('12-06-2023', 'dd-mm-yyyy'), '12:30', '2550801347242', '2990326047985', '2860220120255', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('09-06-2023', 'dd-mm-yyyy'), '10:30', '2590208372108', '2840208187833', '1740101023546', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('17-07-2023', 'dd-mm-yyyy'), '9:00', '2450824027655', '2741110365132', '2910626129376', 'anulat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('18-07-2023', 'dd-mm-yyyy'), '13:00', '1481211067416', '1991119350398', '2860220120255', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('22-08-2023', 'dd-mm-yyyy'), '14:30', '2590208372108', '2880427273556', '1740101023546', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('04-08-2023', 'dd-mm-yyyy'), '12:00', '2590208372108', '2840208187833', '1740101023546', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('26-09-2023', 'dd-mm-yyyy'), '15:00', '2790520462975', '2990326047985', '1701011149984', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('14-09-2023', 'dd-mm-yyyy'), '11:30', '2790520462975', '1991119350398', '1701011149984', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('15-11-2023', 'dd-mm-yyyy'), '10:00', '1481211067416', '2741110365132', '2860220120255', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('08-12-2023', 'dd-mm-yyyy'), '9:30', '2450824027655', '2840208187833', '2910626129376', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('11-12-2023', 'dd-mm-yyyy'), '14:00', '1481211067416', '1870231155913', '2860220120255', 'confirmat');

insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('12-01-2024', 'dd-mm-yyyy'), '9:00', '2810327148055', '2880427273556', '2720714284849', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('22-01-2024', 'dd-mm-yyyy'), '13:30', '2810327148055', '1991119350398', '2720714284849', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('28-02-2024', 'dd-mm-yyyy'), '16:00', '1531216432888', '2840208187833', '1961027099734', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('29-02-2024', 'dd-mm-yyyy'), '14:30', '2521220362521', '2741110365132', '1860627390964', 'anulat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('18-03-2024', 'dd-mm-yyyy'), '11:30', '2810327148055', '2880427273556', '2720714284849', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('19-03-2024', 'dd-mm-yyyy'), '15:30', '2540315166811', '1870231155913', '1701011149984', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('09-04-2024', 'dd-mm-yyyy'), '10:30', '2521220362521', '2840208187833', '1860627390964', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('10-04-2024', 'dd-mm-yyyy'), '12:30', '6191222302883', '1991119350398', '2720714284849', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('15-05-2024', 'dd-mm-yyyy'), '13:00', '5100527453079', '1870231155913', '2860220120255', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('20-05-2024', 'dd-mm-yyyy'), '9:30', '1531216432888', '1991119350398', '1961027099734', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('11-06-2024', 'dd-mm-yyyy'), '15:00', '2580811015607', '2741110365132', '1860627390964', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('17-06-2024', 'dd-mm-yyyy'), '11:00', '2540315166811', '2880427273556', '1701011149984', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('05-07-2024', 'dd-mm-yyyy'), '10:00', '6150117372515', '1991119350398', '2910626129376', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('12-07-2024', 'dd-mm-yyyy'), '9:00', '5100527453079', '1870231155913', '2860220120255', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('08-08-2024', 'dd-mm-yyyy'), '14:00', '6150806200918', '2840208187833', '1961027099734', 'anulat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('02-08-2024', 'dd-mm-yyyy'), '16:00', '2580811015607', '2880427273556', '1860627390964', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('25-09-2024', 'dd-mm-yyyy'), '12:00', '2571028296196', '1991119350398', '1740101023546', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('25-09-2024', 'dd-mm-yyyy'), '10:30', '5130124488723', '2840208187833', '2860220120255', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('11-11-2024', 'dd-mm-yyyy'), '13:30', '2571028296196', '1870231155913', '1740101023546', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('20-12-2024', 'dd-mm-yyyy'), '14:30', '5190429280632', '2741110365132', '1740101023546', 'confirmat');
insert into programare (Data_Programare, Ora_Programare, CNP_Pacient, CNP_Asistent, CNP_Medic, Status)
values (to_date('20-12-2024', 'dd-mm-yyyy'), '15:30', '6140616391347', '2880427273556', '1860627390964', 'confirmat');

commit;

-- material_dentar

insert into material_dentar (Cod_Material, Nume_Material) values ('1', 'FILTEK');
insert into material_dentar (Cod_Material, Nume_Material) values ('2', 'HARMONIZE');
insert into material_dentar (Cod_Material, Nume_Material) values ('3', 'DELTAFIL');
insert into material_dentar (Cod_Material, Nume_Material) values ('4', 'ANALGOMER');
insert into material_dentar (Cod_Material, Nume_Material) values ('5', 'MEPIVASTESIN_ANSETEZIC');
insert into material_dentar (Cod_Material, Nume_Material) values ('6', 'SCANDONEST_ANESTEZIC');
insert into material_dentar (Cod_Material, Nume_Material) values ('7', 'UBISTESIN_FORTE_ANESTEZC');
insert into material_dentar (Cod_Material, Nume_Material) values ('8', 'CLORHEXIDINA');
insert into material_dentar (Cod_Material, Nume_Material) values ('9', 'APA_OXIGENATA');
insert into material_dentar (Cod_Material, Nume_Material) values ('10', 'DIA_PROSEAL');
insert into material_dentar (Cod_Material, Nume_Material) values ('11', 'ENDOMETAZONA');
insert into material_dentar (Cod_Material, Nume_Material) values ('12', 'SEALAPEX');
insert into material_dentar (Cod_Material, Nume_Material) values ('13', 'CRESOTIN');
insert into material_dentar (Cod_Material, Nume_Material) values ('14', 'CALXYD');
insert into material_dentar (Cod_Material, Nume_Material) values ('15', 'FERMIN');
insert into material_dentar (Cod_Material, Nume_Material) values ('16', 'ZETA_PLUS');
insert into material_dentar (Cod_Material, Nume_Material) values ('17', 'ALGINAT');
insert into material_dentar (Cod_Material, Nume_Material) values ('18', 'ORANWASH');

commit;

-- consultatie

insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (1,	to_date('15-01-2019', 'dd-mm-yyyy'), 'EDENTATIE_TOTALA', '2860220120255', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (2,	to_date('16-01-2019', 'dd-mm-yyyy'), 'EDENTATIE_PARTIALA', '1740101023546',	'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (3,	to_date('08-02-2019', 'dd-mm-yyyy'), 'PULPITA',	'1961027099734', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (4,	to_date('22-02-2019', 'dd-mm-yyyy'), 'GANGRENA_COMPICATA',	'1860627390964', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (5,	to_date('05-03-2019', 'dd-mm-yyyy'), 'EDENTATIE_PARTIALA',	'1961027099734', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (6,	to_date('07-03-2019', 'dd-mm-yyyy'), 'CARIE', '1860627390964',	'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (7,	to_date('18-04-2019', 'dd-mm-yyyy'), 'GANGRENA_COMPICATA',	'2910626129376', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (8,	to_date('10-05-2019', 'dd-mm-yyyy'), NULL , '1740101023546', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (9, to_date('13-05-2019', 'dd-mm-yyyy'), NULL, '1961027099734', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (10, to_date('23-07-2019', 'dd-mm-yyyy'), NULL, '2860220120255', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (11, to_date('18-07-2019', 'dd-mm-yyyy'), NULL, '1860627390964', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (12, to_date('14-08-2019', 'dd-mm-yyyy'), 'GANGRENA', '2860220120255', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (13, to_date('19-08-2019', 'dd-mm-yyyy'), NULL, '2910626129376', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (14, to_date('30-09-2019', 'dd-mm-yyyy'), NULL, '1961027099734', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (15, to_date('11-10-2019', 'dd-mm-yyyy'), NULL, '2860220120255', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (16, to_date('12-11-2019', 'dd-mm-yyyy'), NULL, '1740101023546', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (17, to_date('06-12-2019', 'dd-mm-yyyy'), 'CARIE', '1701011149984', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (18, to_date('20-12-2019', 'dd-mm-yyyy'), NULL, '2860220120255', 'ulterioara');

insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (19, to_date('05-01-2021', 'dd-mm-yyyy'), NULL, '1961027099734', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (20, to_date('14-01-2021', 'dd-mm-yyyy'), 'GANGRENA_COMPICATA', '1740101023546', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (21, to_date('26-02-2021', 'dd-mm-yyyy'), NULL, '1860627390964', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (22, to_date('28-02-2021', 'dd-mm-yyyy'), NULL, '1701011149984', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (23, to_date('04-03-2021', 'dd-mm-yyyy'), NULL, '1740101023546', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (24, to_date('12-03-2021', 'dd-mm-yyyy'), NULL, '1740101023546', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (25, to_date('21-04-2021', 'dd-mm-yyyy'), NULL, '2860220120255', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (26, to_date('07-06-2021', 'dd-mm-yyyy'), 'EDENTATIE_TOTALA', '1740101023546', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (27, to_date('08-07-2021', 'dd-mm-yyyy'), 'EDENTATIE_PARTIALA', '2720714284849', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (28, to_date('12-07-2021', 'dd-mm-yyyy'), NULL, '1740101023546', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (29, to_date('24-08-2021', 'dd-mm-yyyy'), NULL, '2720714284849', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (30, to_date('29-09-2021', 'dd-mm-yyyy'), 'CARIE', '1860627390964', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (31, to_date('14-09-2021', 'dd-mm-yyyy'), NULL, '1740101023546', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (32, to_date('08-11-2021', 'dd-mm-yyyy'), 'CARIE', '1740101023546', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (33, to_date('17-11-2021', 'dd-mm-yyyy'), NULL, '2720714284849', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (34, to_date('23-12-2021', 'dd-mm-yyyy'), 'GANGRENA', '1701011149984', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (35, to_date('29-12-2021', 'dd-mm-yyyy'), NULL, '2720714284849', 'ulterioara');

insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (36, to_date('17-01-2022', 'dd-mm-yyyy'), NULL, '1860627390964', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (37, to_date('11-02-2022', 'dd-mm-yyyy'), NULL, '2860220120255', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (38, to_date('21-02-2022', 'dd-mm-yyyy'), NULL, '1701011149984', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (39, to_date('14-03-2022', 'dd-mm-yyyy'), 'GANGRENA_COMPICATA', '2910626129376', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (40, to_date('04-03-2022', 'dd-mm-yyyy'), 'PULPITA', '2720714284849', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (41, to_date('05-04-2022', 'dd-mm-yyyy'), NULL, '2720714284849', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (42, to_date('19-04-2022', 'dd-mm-yyyy'), NULL, '1860627390964', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (43, to_date('15-05-2022', 'dd-mm-yyyy'), 'EDENTATIE_PARTIALA', '2860220120255', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (44, to_date('06-06-2022', 'dd-mm-yyyy'), 'EDENTATIE_TOTALA', '2910626129376', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (45, to_date('20-07-2022', 'dd-mm-yyyy'), 'CARIE', '2720714284849', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (46, to_date('18-07-2022', 'dd-mm-yyyy'), NULL, '2860220120255', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (47, to_date('15-08-2022', 'dd-mm-yyyy'), NULL, '1740101023546', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (48, to_date('28-09-2022', 'dd-mm-yyyy'), NULL, '2910626129376', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (49, to_date('20-09-2022', 'dd-mm-yyyy'), NULL, '1860627390964', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (50, to_date('09-11-2022', 'dd-mm-yyyy'), 'GANGRENA_COMPICATA', '1740101023546', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (51, to_date('15-11-2022', 'dd-mm-yyyy'), 'EDENTATIE_PARTIALA', '2720714284849', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (52, to_date('13-12-2022', 'dd-mm-yyyy'), NULL, '2720714284849', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (53, to_date('21-12-2022', 'dd-mm-yyyy'), NULL, '1961027099734', 'initiala');

insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (54, to_date('10-01-2023', 'dd-mm-yyyy'), NULL, '1961027099734', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (55, to_date('27-02-2023', 'dd-mm-yyyy'), NULL, '2720714284849', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (56, to_date('07-02-2023', 'dd-mm-yyyy'), NULL, '1740101023546', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (57, to_date('03-03-2023', 'dd-mm-yyyy'), 'EDENTATIE_TOTALA', '2720714284849', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (58, to_date('13-03-2023', 'dd-mm-yyyy'), 'GANGRENA', '1701011149984','initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (59, to_date('11-04-2023', 'dd-mm-yyyy'), NULL, '1701011149984', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (60, to_date('19-05-2023', 'dd-mm-yyyy'), 'EDENTATIE_PARTIALA', '2860220120255', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (61, to_date('24-04-2023', 'dd-mm-yyyy'), NULL, '2720714284849', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (62, to_date('05-05-2023', 'dd-mm-yyyy'), 'GANGRENA_COMPLICATA', '2910626129376', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (63, to_date('12-06-2023', 'dd-mm-yyyy'), NULL, '2860220120255', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (64, to_date('09-06-2023', 'dd-mm-yyyy'), 'CARIE', '1740101023546', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (65, to_date('18-07-2023', 'dd-mm-yyyy'), 'PULPITA', '2860220120255', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (66, to_date('22-08-2023', 'dd-mm-yyyy'), 'EDENTATIE_PARTIALA', '1740101023546', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (67, to_date('04-08-2023', 'dd-mm-yyyy'), NULL, '1740101023546', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (68, to_date('26-09-2023', 'dd-mm-yyyy'), NULL, '1701011149984', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (69, to_date('14-09-2023', 'dd-mm-yyyy'), 'PULPITA', '1701011149984', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (70, to_date('15-11-2023', 'dd-mm-yyyy'), NULL, '2860220120255', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (71, to_date('08-12-2023', 'dd-mm-yyyy'), 'PULPITA', '2910626129376', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (72, to_date('11-12-2023', 'dd-mm-yyyy'), NULL, '2860220120255', 'ulterioara');

insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (73, to_date('12-01-2024', 'dd-mm-yyyy'), 'GANGRENA_COMPLICATA', '2720714284849', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (74, to_date('22-01-2024', 'dd-mm-yyyy'), 'PULPITA', '2720714284849', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (75, to_date('28-02-2024', 'dd-mm-yyyy'), 'EDENTATIE_TOTALA', '1961027099734', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (76, to_date('18-03-2024', 'dd-mm-yyyy'), NULL, '2720714284849', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (77, to_date('19-03-2024', 'dd-mm-yyyy'), 'EDENTATIE_TOTALA', '1701011149984', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (78, to_date('09-04-2024', 'dd-mm-yyyy'), NULL, '1860627390964', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (79, to_date('10-04-2024', 'dd-mm-yyyy'), NULL, '2720714284849', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (80, to_date('15-05-2024', 'dd-mm-yyyy'), 'CARIE', '2860220120255', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (81, to_date('20-05-2024', 'dd-mm-yyyy'), NULL, '1961027099734', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (82, to_date('11-06-2024', 'dd-mm-yyyy'), 'EDENTATIE_TOTALA', '1860627390964', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (83, to_date('17-06-2024', 'dd-mm-yyyy'), NULL, '1701011149984', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (84, to_date('05-07-2024', 'dd-mm-yyyy'), NULL, '2910626129376', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (85, to_date('12-07-2024', 'dd-mm-yyyy'), NULL, '2860220120255', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (86, to_date('02-08-2024', 'dd-mm-yyyy'), NULL, '1860627390964', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (87, to_date('25-09-2024', 'dd-mm-yyyy'), 'EDENTATIE_PARTIALA', '1740101023546', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (88, to_date('25-09-2024', 'dd-mm-yyyy'), 'CARIE', '2860220120255', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (89, to_date('11-11-2024', 'dd-mm-yyyy'), NULL, '1740101023546', 'ulterioara');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (90, to_date('20-12-2024', 'dd-mm-yyyy'), NULL, '1740101023546', 'initiala');
insert into consultatie (Cod_Consultatie, Data_Consultatie, Diagnostic, CNP_Medic, Tip_Consultatie)
values (91, to_date('20-12-2024', 'dd-mm-yyyy'), NULL, '1860627390964', 'initiala');

commit;

-- radiografie

insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (1,	to_date('16-01-2019', 'dd-mm-yyyy'),	1);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (2,	to_date('17-01-2019', 'dd-mm-yyyy'),	2);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (3,	to_date('08-02-2019', 'dd-mm-yyyy'),	3);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (4,	to_date('22-02-2019', 'dd-mm-yyyy'),	4);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (5,	to_date('06-03-2019', 'dd-mm-yyyy'),	5);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (6,	to_date('08-03-2019', 'dd-mm-yyyy'),	6);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (7,	to_date('19-04-2019', 'dd-mm-yyyy'),	7);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (8,	to_date('19-07-2019', 'dd-mm-yyyy'),	11);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (9,	to_date('06-12-2019', 'dd-mm-yyyy'),	17);

insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (10,	to_date('06-01-2021', 'dd-mm-yyyy'),	19);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (11,	to_date('15-01-2021', 'dd-mm-yyyy'),	20);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (12,	to_date('05-03-2021', 'dd-mm-yyyy'),	23);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (13,	to_date('22-04-2021', 'dd-mm-yyyy'),	25);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (14,	to_date('09-07-2021', 'dd-mm-yyyy'),	27);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (15,	to_date('30-09-2021', 'dd-mm-yyyy'),	30);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (16,	to_date('15-09-2021', 'dd-mm-yyyy'),	31);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (17,	to_date('23-12-2021', 'dd-mm-yyyy'),	34);

insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (18,	to_date('11-02-2022', 'dd-mm-yyyy'),	37);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (19,	to_date('15-03-2022', 'dd-mm-yyyy'),	39);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (20,	to_date('04-03-2022', 'dd-mm-yyyy'),	40);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (21,	to_date('16-05-2022', 'dd-mm-yyyy'),	43);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (22,	to_date('07-06-2022', 'dd-mm-yyyy'),	44);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (23,	to_date('21-07-2022', 'dd-mm-yyyy'),	45);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (24,	to_date('20-09-2022', 'dd-mm-yyyy'),	49);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (25,	to_date('09-11-2022', 'dd-mm-yyyy'),	50);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (26,	to_date('15-11-2022', 'dd-mm-yyyy'),	51);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (27,	to_date('21-12-2022', 'dd-mm-yyyy'),	53);

insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (28,	to_date('27-02-2023', 'dd-mm-yyyy'),	55);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (29,	to_date('03-03-2023', 'dd-mm-yyyy'),	57);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (30,	to_date('14-03-2023', 'dd-mm-yyyy'),	58);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (31,	to_date('19-05-2023', 'dd-mm-yyyy'),	60);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (32,	to_date('05-05-2023', 'dd-mm-yyyy'),	62);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (33,	to_date('09-06-2023', 'dd-mm-yyyy'),	64);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (34,	to_date('18-07-2023', 'dd-mm-yyyy'),	65);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (35,	to_date('14-09-2023', 'dd-mm-yyyy'),	69);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (36,	to_date('08-12-2023', 'dd-mm-yyyy'),	71);

insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (37,	to_date('12-01-2024', 'dd-mm-yyyy'),	73);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (38,	to_date('20-03-2024', 'dd-mm-yyyy'),	77);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (39,	to_date('10-04-2024', 'dd-mm-yyyy'),	79);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (40,	to_date('12-06-2024', 'dd-mm-yyyy'),	82);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (41,	to_date('05-07-2024', 'dd-mm-yyyy'),	84);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (42,	to_date('26-09-2024', 'dd-mm-yyyy'),	87);
insert into radiografie (Cod_Radiografie, Data_Radiografie, Cod_Consultatie)
values (43,	to_date('26-09-2024', 'dd-mm-yyyy'),	88);

commit;

-- proteze

insert into proteze (Tip_Proteza, CNP_Tehnician, Cod_Consultatie)
values ('proteza_mobila', '2950620056983', 1);
insert into proteze (Tip_Proteza, CNP_Tehnician, Cod_Consultatie)
values ('proteza_mobila', '1800103023467', 1);
insert into proteze (Tip_Proteza, CNP_Tehnician, Cod_Consultatie)
values ('lucrare_fixa', '2950620056983', 2);
insert into proteze (Tip_Proteza, CNP_Tehnician, Cod_Consultatie)
values ('proteza_mobila', '2720520066536', 5);
insert into proteze (Tip_Proteza, CNP_Tehnician, Cod_Consultatie)
values ('proteza_mobila', '2761119098701', 26);
insert into proteze (Tip_Proteza, CNP_Tehnician, Cod_Consultatie)
values ('proteza_mobila', '1950313207469', 26);
insert into proteze (Tip_Proteza, CNP_Tehnician, Cod_Consultatie)
values ('lucrare_fixa', '2840901440741', 27);
insert into proteze (Tip_Proteza, CNP_Tehnician, Cod_Consultatie)
values ('lucrare_fixa', '2761119098701', 43);
insert into proteze (Tip_Proteza, CNP_Tehnician, Cod_Consultatie)
values ('proteza_mobila', '1691104025342', 44);
insert into proteze (Tip_Proteza, CNP_Tehnician, Cod_Consultatie)
values ('lucrare_fixa', '1720707153395', 51);
insert into proteze (Tip_Proteza, CNP_Tehnician, Cod_Consultatie)
values ('lucrare_fixa', '1880730335515', 51);
insert into proteze (Tip_Proteza, CNP_Tehnician, Cod_Consultatie)
values ('proteza_mobila', '2720520066536', 57);
insert into proteze (Tip_Proteza, CNP_Tehnician, Cod_Consultatie)
values ('lucrare_fixa', '2951112293744', 60);
insert into proteze (Tip_Proteza, CNP_Tehnician, Cod_Consultatie)
values ('lucrare_fixa', '1720707153395', 66);
insert into proteze (Tip_Proteza, CNP_Tehnician, Cod_Consultatie)
values ('proteza_mobila', '1950313207469', 75);
insert into proteze (Tip_Proteza, CNP_Tehnician, Cod_Consultatie)
values ('proteza_mobila', '1800103023467', 75);
insert into proteze (Tip_Proteza, CNP_Tehnician, Cod_Consultatie)
values ('proteza_mobila', '2840901440741', 77);
insert into proteze (Tip_Proteza, CNP_Tehnician, Cod_Consultatie)
values ('proteza_mobila', '2951112293744', 82);
insert into proteze (Tip_Proteza, CNP_Tehnician, Cod_Consultatie)
values ('lucrare_fixa', '1880730335515', 87);

commit;

-- tratament

insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (1, 2, 'in_desfasurare', 'AMPRENTA', 500, 10);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (2, 3, 'in_desfasurare', 'TRATAMENT_DE_CANAL', 250, 30);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (3, 4, 'terminat', 'EXTRACTIE', 100, 20);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (4, 5, 'in_desfasurare', 'AMPRENTA', 1600, 15);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (5, 6, 'in_desfasurare', 'OBTURATIE_COMPOZIT', 150, 15);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (6, 7, 'terminat', 'EXTRACTIE', 150, 20);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (7, 8, 'terminat', NULL, NULL, 10);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (8, 9, 'terminat', NULL, NULL, 15);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (9, 10, 'in_desfasurare', 'AMPRENTA', 1600, 10);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (10, 12, 'in_desfasurare', 'TRATAMENT_DE_CANAL', 250, 30);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (11, 14, 'terminat', 'TRATAMENT_DE_CANAL', 250, 30);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (12, 15, 'terminat', NULL, NULL, 10);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (13, 17, NULL, 'OBTURATIE_COMPOZIT', 150, 15);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (14, 18, 'terminat', NULL, NULL, 15);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (15, 20, 'in_desfasurare', 'EXTRACTIE', 100, 30);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (16, 21, 'terminat', 'OBTURATIE_GLASSIONOMER', 100, 30);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (17, 22, NULL, 'OBTURATIE_GLASSIONOMER', 100, 30);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (18, 24, 'terminat', NULL, NULL, 10);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (19, 26, 'in_desfasurare', 'AMPRENTA', 1600, 10);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (20, 27, 'in_desfasurare', 'AMPRENTA', 750, 15);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (21, 28, 'terminat', NULL, NULL, 10);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (22, 29, 'in_desfasurare', 'AMPRENTA', 750, 10);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (23, 30, 'in_desfasurare', 'OBTURATIE_COMPOZIT', 150, 15);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (24, 32, 'terminat', NULL, NULL, 10);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (25, 33, 'terminat', NULL, NULL, 10);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (26, 34, 'in_desfasurare', 'TRATAMENT_DE_CANAL', 250, 30);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (27, 36, 'terminat', 'OBTURATIE_GLASSIONOMER', 100, 30);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (28, 38, 'terminat', NULL, NULL, 15);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (29, 39, 'terminat', 'EXTRACTIE', 150, 30);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (30, 40, 'in_desfasurare', 'TRATAMENT_DE_CANAL', 250, 40);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (31, 41, 'terminat', NULL, NULL, 15);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (32, 43, 'in_desfasurare', 'AMPRENTA', 1000, 10);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (33, 44, 'in_desfasurare', 'AMPRENTA', 1600, 10);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (34, 45, 'terminat', NULL, NULL, 15);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (35, 46, 'terminat', NULL, NULL, 10);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (36, 48, 'terminat', NULL, NULL, 15);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (37, 50, 'terminat', 'EXTRACTIE', 100, 30);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (38, 51, 'in_desfasurare', 'AMPRENTA', 750, 15);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (39, 52, 'terminat', NULL, NULL, 10);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (40, 57, 'in_desfasurare', 'AMPRENTA', 1600, 20);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (41, 58, 'in_desfasurare', 'TRATAMENT_DE_CANAL', 250, 45);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (42, 59, 'terminat', NULL, NULL, 15);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (43, 60, 'in_desfasurare', 'AMPRENTA', 500, 15);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (44, 61, 'terminat', NULL, NULL, 10);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (45, 62, 'terminat', 'EXTRACTIE', 100, 20);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (46, 63, 'terminat', NULL, NULL, 10);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (47, 64, 'terminat', NULL, NULL, 10);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (48, 65, 'in_desfasurare', 'TRATAMENT_DE_CANAL', 250, 30);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (49, 66, 'in_desfasurare', 'AMPRENTA', 250, 15);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (50, 67, 'terminat', NULL, NULL, 10);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (51, 68, 'terminat', NULL, NULL, 15);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (52, 69, 'in_desfasurare', 'TRATAMENT_DE_CANAL', 250, 35);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (53, 71, 'terminat', 'TRATAMENT_DE_CANAL', 250, 40);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (54, 72, 'terminat', NULL, NULL, 15);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (55, 73, 'terminat', 'EXTRACTIE', 150, 25);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (56, 74, 'in_desfasurare', 'TRATAMENT_DE_CANAL', 250, 30);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (57, 75, 'in_desfasurare', 'AMPRENTA', 1600, 20);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (58, 76, 'terminat', NULL, NULL, 20);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (59, 77, 'in_desfasurare', 'AMPRENTA', 1600, 15);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (60, 80, 'in_desfasurare', 'OBTURATIE_COMPOZIT', 150, 25);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (61, 82, 'in_desfasurare', 'AMPRENTA', 1600, 15);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (62, 83, 'terminat', NULL, NULL, 10);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (63, 85, 'terminat', 'OBTURATIE_GLASSIONOMER', 100, 30);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (64, 86, 'terminat', NULL, NULL, 10);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (65, 87, 'in_desfasurare', 'AMPRENTA', 500, 10);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (66, 88, 'terminat', 'OBTURATIE_GLASSIONOMER', 100, 30);
insert into tratament (Cod_Tratament, Cod_Consultatie, Status, Tip_Tratament, Cost_Tratament, Durata_Tratament)
values (67, 89, 'terminat', NULL, NULL, 10);

commit;

-- utilizare_material

insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (1, 16, '15g');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (1, 18, '25mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (2, 5, '2ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (2, 8, '20ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (2, 9, '20ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (2, 11, '0.4mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (3, 7, '2ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (4, 16, '15g');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (4, 18, '25mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (5, 1, '0.1mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (6, 2, '0.05mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (6, 7, '2ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (9, 17, '30g');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (10, 6, '2ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (10, 8, '20ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (10, 9, '20ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (10, 10, '0.5mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (11, 5, '2ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (11, 8, '20ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (11, 9, '20ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (11, 12, '0.4mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (13, 1, '0.1mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (13, 2, '0.05mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (15, 7, '2ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (16, 3, '0.05mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (16, 4, '0.07mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (17, 3, '0.05mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (17, 4, '0.07mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (19, 17, '30g');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (20, 16, '15g');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (20, 18, '25mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (22, 16, '15g');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (22, 18, '25mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (23, 1, '0.1mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (23, 2, '0.05mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (26, 6, '2ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (26, 8, '20ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (26, 9, '20ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (26, 12, '0.4mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (27, 3, '0.05mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (27, 4, '0.07mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (29, 7, '2ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (30, 5, '2ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (30, 8, '20ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (30, 9, '20ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (30, 10, '0.4mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (32, 16, '15g');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (32, 18, '25mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (33, 17, '30g');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (37, 7, '2ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (38, 16, '15g');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (38, 18, '25mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (40, 17, '30g');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (41, 6, '2ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (41, 8, '20ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (41, 9, '20ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (41, 10, '0.5mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (43, 16, '15g');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (43, 18, '25mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (45, 7, '2ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (48, 5, '2ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (48, 8, '20ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (48, 9, '20ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (48, 11, '0.4mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (49, 16, '15g');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (49, 18, '25mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (52, 6, '2ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (52, 8, '20ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (52, 9, '20ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (52, 12, '0.4mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (53, 5, '2ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (53, 8, '20ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (53, 9, '20ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (53, 10, '0.5mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (55, 7, '2ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (56, 6, '2ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (56, 8, '20ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (56, 9, '20ml');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (56, 11, '0.4mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (57, 17, '30g');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (59, 17, '30g');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (60, 1, '0.1mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (60, 2, '0.05mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (61, 17, '30g');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (63, 3, '0.05mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (63, 4, '0.07mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (65, 16, '15g');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (65, 18, '25mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (66, 3, '0.05mg');
insert into utilizare_material (Cod_Tratament, Cod_Material, Cantitate_Folosita) values (66, 4, '0.07mg');

commit;

