CREATE TABLE Consulta (
    IDCons INT IDENTITY(1,1) PRIMARY KEY,
    NumeroCuenta CHAR(11),
    Estudiante  VARCHAR(100),
    fecha       DATE NOT NULL,                          
    hora        TIME(0) NOT NULL,                       
    CONSTRAINT UQ_Consulta_horario UNIQUE (fecha, hora, NumeroCuenta)
);


INSERT INTO Consulta (NumeroCuenta, Estudiante, fecha, hora) VALUES
('20232000646', 'Carlos Andrés Mejía Rivera',       '2026-12-01', '08:00'),
('20242030418', 'María Fernanda Castillo Ordóñez',  '2026-12-01', '08:30'),
('20252001835', 'José Daniel Herrera Banegas',      '2026-12-01', '09:00')

select * from Consulta

