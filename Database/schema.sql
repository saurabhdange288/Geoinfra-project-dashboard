/*Created table Projects*/
CREATE TABLE Projects(
project_id varchar(10) PRIMARY KEY,
project_name varchar(100),
location varchar(50),
start_date date
);

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
AND table_type = 'BASE TABLE';

/*values inserted*/
INSERT INTO Projects VALUES(
'P01','North Zone Water Suppy Scheme','Pune','2026-08-01'
);

INSERT INTO Projects VALUES
('P02','East Zone Distribution Network','Pune','2026-08-15'),
('P03','South Zone Trunk Main','Pune','2026-09-01'),
('P04','Rural Water Supply Scheme','Nashik','2026-09-15'),
('P05','West Zone Feder Main','Satara','2026-10-01');

SELECT * FROM Projects;

/*Created Pipeline Table*/
CREATE TABLE Pipeline(
pipeline_id varchar(10) PRIMARY KEY,
project_id varchar(10),
pipeline_name varchar(100),
diameter_mm int,
material varchar(100),
planned_length_m int,
FOREIGN KEY(project_id) references Projects);

/*added one check constraint at planned_lenth_m */
ALTER TABLE Pipeline
ADD CONSTRAINT planned_length
CHECK(planned_length_m > 0)

/*values inserted in Pipelines*/
INSERT INTO Pipeline values
('PL01','P01','Main Line A',300,'DI',600),
('PL02','P01','Brach Line A1',160,'HDPE',400),
('PL03','P02','Main Line B',250,'DI',500),
('PL04','P02','Branch Line B1',110,'HDPE',350),
('PL05','P03','Truck Main C',400,'DI',1200),
('PL06','P03','Branch Line C1',160,'HDPE',300),
('PL07','P04','Rising Main D',200,'DI',450),
('PL08','P04','Village Line D1',110,'HDPE',250),
('PL09','P05','Feeder Main E',315,'HDPE',800),
('PL10','P05','Branch Line E1',110,'HDPE',200);

SELECT * FROM Pipeline

/*crested Pipeline_Progress table*/
CREATE TABLE Pipeline_Progress(
progress_id varchar(10) PRIMARY KEY,
pipeline_id varchar(10),
progress_date date,
length_laid_m int CHECK(length_laid_m >0),
recorded_by varchar(10),
FOREIGN KEY(pipeline_id) REFERENCES Pipeline);

/*inserted values*/
INSERT INTO Pipeline_Progress VALUES
('PR01','PL01','2026-09-05',250,'E01'),
('PR02','PL01','2026-09-20',200,'E01'),
('PR03','PL01','2026-10-04',150,'E02'),
('PR04','PL02','2026-10-12',180,'E02'),
('PR05','PL02','2026-11-02',100,'E01'),
('PR06','PL03','2026-09-18',200,'E03'),
('PR07','PL03','2026-10-09',150,'E03'),
('PR08','PL04','2026-10-28',120,'E04'),
('PR09','PL05','2026-10-06',300,'E02'),
('PR10','PL05','2026-11-10',150,'E05'),
('PR11','PL07','2026-11-03',90,'E04'),
('PR12','PL09','2026-10-15',300,'E05'),
('PR13','PL09','2026-10-30',250,'E05'),
('PR14','PL09','2026-11-12',150,'E03'),
('PR15','PL10','2026-11-14',100,'E05');

SELECT * FROM Pipeline_Progress;

























