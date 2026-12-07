-- TABLAS SUDECAD

-- TABLA CONSULTA

CREATE TABLE Consulta 
(
    IDCons INT IDENTITY(1,1) PRIMARY KEY,
    NumeroCuenta CHAR(11),
    Estudiante  VARCHAR(100),
    Fecha DATE NOT NULL,
    Hora TIME(0) NOT NULL,
    IdPaciente INT NULL,
    IdArea INT NULL,
    IdUsuario INT NULL,
    Duracion INT NULL,
    Motivo VARCHAR(200) NULL,
    Estado VARCHAR(20) NOT NULL DEFAULT 'Pendiente',                    
    CONSTRAINT UQ_Consulta_horario UNIQUE (fecha, hora, NumeroCuenta)
    CONSTRAINT FK_Consulta_Paciente FOREIGN KEY (IdPaciente) REFERENCES Paciente(IdPaciente),

    CONSTRAINT FK_Consulta_Area FOREIGN KEY (IdArea) REFERENCES Area(IdArea),

    CONSTRAINT FK_Consulta_Usuario FOREIGN KEY (IdUsuario) REFERENCES Usuario(IdUsuario)
)

INSERT INTO Consulta (NumeroCuenta, Estudiante, fecha, hora) VALUES
('20232000646', 'Carlos Andrés Mejía Rivera',       '2026-12-01', '08:00'),
('20242030418', 'María Fernanda Castillo Ordóñez',  '2026-12-01', '08:30'),
('20252001835', 'José Daniel Herrera Banegas',      '2026-12-01', '09:00')

select * from Consulta

-- TABLA AREA

CREATE TABLE Area
(
    IdArea INT IDENTITY(1,1) PRIMARY KEY,
    NombreArea VARCHAR(50) NOT NULL UNIQUE,
    DuracionCita INT NOT NULL,
    HoraInicio TIME(0) NOT NULL,
    HoraFin TIME(0) NOT NULL,
    Activo BIT NOT NULL DEFAULT 1,

    CHECK (DuracionCita > 0),
    CHECK (HoraInicio < HoraFin)
)
GO

-- TABLA USUARIO

CREATE TABLE Usuario
(
    IdUsuario INT IDENTITY(1,1) PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    Usuario VARCHAR(50) NOT NULL UNIQUE,
    ContrasenaHash VARCHAR(255) NOT NULL,
    Rol VARCHAR(20) NOT NULL,
    IdArea INT NULL,
    Activo BIT NOT NULL DEFAULT 1,

    FOREIGN KEY (IdArea) REFERENCES Area(IdArea),

    CHECK (Rol IN ('Administrador', 'Recepcionista', 'Profesional')),

    CHECK ((Rol = 'Profesional' AND IdArea IS NOT NULL) OR (Rol IN ('Administrador', 'Recepcionista') AND IdArea IS NULL)
    )
)
GO

-- TABLA PACIENTE

CREATE TABLE Paciente
(
    IdPaciente INT IDENTITY(1,1) PRIMARY KEY,
    NumeroCuenta CHAR(11) NOT NULL UNIQUE,
    Identidad VARCHAR(15) NULL,
    Nombres VARCHAR(100) NOT NULL,
    PrimerApellido VARCHAR(50) NOT NULL,
    SegundoApellido VARCHAR(50) NULL,
    FechaNacimiento DATE NOT NULL,
    Sexo VARCHAR(15) NOT NULL,
    EstadoCivil VARCHAR(20) NULL,
    Carrera VARCHAR(100) NOT NULL,
    Direccion VARCHAR(250) NULL,
    LugarProcedencia VARCHAR(100) NULL,
    Telefono VARCHAR(20) NULL,
    ContactoEmergencia VARCHAR(100) NULL,
    TelefonoEmergencia VARCHAR(20) NULL,
    SeguroMedico VARCHAR(50) NULL,
    FechaRegistro DATETIME NOT NULL DEFAULT GETDATE(),
    Activo BIT NOT NULL DEFAULT 1
)
GO

-- TABLA EXPEDIENTE

CREATE TABLE Expediente
(
    IdExpediente INT IDENTITY(1,1) PRIMARY KEY,
    IdPaciente INT NOT NULL UNIQUE,
    FechaApertura DATETIME NOT NULL DEFAULT GETDATE(),
    AntecedentesFamiliares VARCHAR(MAX) NULL,
    AntecedentesPersonales VARCHAR(MAX) NULL,
    AntecedentesQuirurgicos VARCHAR(MAX) NULL,
    Alergias VARCHAR(MAX) NULL,
    MedicamentosHabituales VARCHAR(MAX) NULL,
    HabitosToxicologicos VARCHAR(MAX) NULL,
    Observaciones VARCHAR(MAX) NULL,

    FOREIGN KEY (IdPaciente) REFERENCES Paciente(IdPaciente)
)
GO

-- TABLA ATENCION MEDICA

CREATE TABLE AtencionMedica
(
    IdAtencion INT IDENTITY(1,1) PRIMARY KEY,
    IdExpediente INT NOT NULL,
    IDCons INT NULL,
    IdUsuario INT NOT NULL,
    IdArea INT NOT NULL,
    FechaHora DATETIME NOT NULL DEFAULT GETDATE(),
    TipoAtencion VARCHAR(20) NOT NULL DEFAULT 'Consulta',
    MotivoConsulta VARCHAR(250) NOT NULL,

    Peso DECIMAL(6,2) NULL,
    Talla DECIMAL(6,2) NULL,
    Temperatura DECIMAL(4,1) NULL,
    PresionArterial VARCHAR(20) NULL,
    Pulso INT NULL,

    HEA VARCHAR(MAX) NULL,
    ExamenFisico VARCHAR(MAX) NULL,
    Diagnostico VARCHAR(MAX) NULL,
    Indicaciones VARCHAR(MAX) NULL,
    Observaciones VARCHAR(MAX) NULL,
    RemitidoA VARCHAR(100) NULL,
    ProximaCita DATE NULL,

    FOREIGN KEY (IdExpediente) REFERENCES Expediente(IdExpediente),

    CONSTRAINT FK_AtencionMedica_Consulta FOREIGN KEY (IDCons) REFERENCES Consulta(IDCons),

    FOREIGN KEY (IdUsuario) REFERENCES Usuario(IdUsuario),

    FOREIGN KEY (IdArea) REFERENCES Area(IdArea),

    CHECK (TipoAtencion IN ('Consulta', 'Emergencia')),
    CHECK (Peso > 0),
    CHECK (Talla > 0),
    CHECK (Pulso > 0)
)
GO

-- EVITAMOS REGISTRAR DOS ATENCIONES PARA UNA MISMA CITA

CREATE UNIQUE INDEX UQ_AtencionMedica_Consulta
ON AtencionMedica(IDCons)
WHERE IDCons IS NOT NULL
GO

-- CONSULTAS COMPROBACION

SELECT * FROM Area;

SELECT IdUsuario, Nombre, Usuario, Rol, IdArea, Activo
FROM Usuario;

SELECT * FROM Paciente;

SELECT * FROM Expediente;

SELECT * FROM Consulta;

SELECT * FROM AtencionMedica;
