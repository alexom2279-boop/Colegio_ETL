BEGIN TRANSACTION;
CREATE TABLE alumnos (
    id_alumno TEXT PRIMARY KEY,
    nombre TEXT NOT NULL,
    apellido TEXT NOT NULL,
    grado INTEGER NOT NULL,
    correo TEXT,
    fecha_nacimiento TEXT
);
INSERT INTO "alumnos" VALUES('A001','Laura','Gómez',6,'laura.gomez@colegio.edu','2013-05-12');
INSERT INTO "alumnos" VALUES('A002','Camilo','Ruiz',6,'camilo.ruiz@colegio.edu','2013-11-23');
INSERT INTO "alumnos" VALUES('A003','Valentina','Moreno',7,'valentina.moreno@colegio.edu','2012-03-04');
INSERT INTO "alumnos" VALUES('A004','Santiago','Rojas',7,'santiago.rojas@colegio.edu','2012-09-15');
INSERT INTO "alumnos" VALUES('A005','María','Quintero',8,'maria.quintero@colegio.edu','2011-07-28');
INSERT INTO "alumnos" VALUES('A006','Andrés','Pérez',8,'andres.perez@colegio.edu','2011-12-10');
INSERT INTO "alumnos" VALUES('A007','Nicolás','Castro',9,'nicolas.castro@colegio.edu','2010-02-19');
INSERT INTO "alumnos" VALUES('A008','Sofía','Salazar',9,'sofia.salazar@colegio.edu','2010-08-30');
CREATE TABLE calificaciones (
    id_alumno TEXT NOT NULL,
    asignatura TEXT NOT NULL,
    periodo INTEGER NOT NULL,
    nota REAL,
    nota_original REAL,
    PRIMARY KEY (id_alumno, asignatura, periodo),
    FOREIGN KEY (id_alumno) REFERENCES alumnos(id_alumno)
);
INSERT INTO "calificaciones" VALUES('A001','Matemáticas',1,4.5,4.5);
INSERT INTO "calificaciones" VALUES('A001','Ciencias',1,4.0,4.0);
INSERT INTO "calificaciones" VALUES('A001','Lengua',1,5.0,5.1);
INSERT INTO "calificaciones" VALUES('A002','Matemáticas',1,3.2,3.2);
INSERT INTO "calificaciones" VALUES('A002','Ciencias',1,2.8,2.8);
INSERT INTO "calificaciones" VALUES('A003','Matemáticas',1,4.8,4.8);
INSERT INTO "calificaciones" VALUES('A003','Lengua',1,4.1,4.1);
INSERT INTO "calificaciones" VALUES('A004','Ciencias',1,NULL,-0.2);
INSERT INTO "calificaciones" VALUES('A005','Lengua',1,3.9,3.9);
INSERT INTO "calificaciones" VALUES('A006','Matemáticas',1,2.5,2.5);
INSERT INTO "calificaciones" VALUES('A007','Ciencias',1,4.6,4.6);
INSERT INTO "calificaciones" VALUES('A008','Matemáticas',1,4.0,4.0);
INSERT INTO "calificaciones" VALUES('A008','Lengua',1,3.7,3.7);
CREATE TABLE matriculas (
    id_alumno TEXT PRIMARY KEY,
    anio INTEGER,
    estado TEXT,
    jornada TEXT,
    FOREIGN KEY (id_alumno) REFERENCES alumnos(id_alumno)
);
INSERT INTO "matriculas" VALUES('A001',2024,'Activa','M');
INSERT INTO "matriculas" VALUES('A002',2024,'Activa','T');
INSERT INTO "matriculas" VALUES('A003',2024,'Activa','M');
INSERT INTO "matriculas" VALUES('A004',2024,'Retirada','M');
INSERT INTO "matriculas" VALUES('A005',2024,'Activa','T');
INSERT INTO "matriculas" VALUES('A006',2024,'Activa','M');
INSERT INTO "matriculas" VALUES('A007',2024,'Activa','T');
INSERT INTO "matriculas" VALUES('A008',2024,'Activa','M');
COMMIT;
