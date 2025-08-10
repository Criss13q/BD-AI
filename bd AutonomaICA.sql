-- ============================================
-- Script de creación BD UniversidadAutonomaIca
-- SQL Server - Versión optimizada
-- ============================================

CREATE DATABASE UniversidadAI;


USE UniversidadAI;


CREATE TABLE Sede (
    id_sede INT IDENTITY(1,1) PRIMARY KEY,
    direccion VARCHAR(100) NOT NULL, 
    ciudad VARCHAR(50) NOT NULL,
    telefono VARCHAR(15),
    tipo_sede VARCHAR(10) NOT NULL CHECK(tipo_sede IN ('principal', 'regional'))
);

CREATE TABLE Facultad (
    id_facultad INT IDENTITY(1,1) PRIMARY KEY,
    nombre_facultad VARCHAR(100) NOT NULL,
    codigo_facultad VARCHAR(10) UNIQUE NOT NULL,
    descripcion TEXT,
    id_sede INT,
    FOREIGN KEY (id_sede) REFERENCES Sede(id_sede)
);

CREATE TABLE Departamento (
    id_departamento INT IDENTITY(1,1) PRIMARY KEY,
    nombre_departamento VARCHAR(100) NOT NULL,
    descripcion TEXT,
    id_facultad INT,
    FOREIGN KEY (id_facultad) REFERENCES Facultad(id_facultad)
);

CREATE TABLE Carrera (
    id_carrera INT IDENTITY(1,1) PRIMARY KEY,
    nombre_carrera VARCHAR(100) NOT NULL,
    duracion_anios VARCHAR(10) NOT NULL,
    titulo_otorgado VARCHAR(50) NOT NULL,
    modalidad VARCHAR(20) NOT NULL CHECK(modalidad IN ('presencial', 'virtual', 'semipresencial')),
    id_facultad INT,
    FOREIGN KEY (id_facultad) REFERENCES Facultad(id_facultad)
);

CREATE TABLE Aula (
    id_aula INT IDENTITY(1,1) PRIMARY KEY,
    codigo_aula CHAR(4) UNIQUE NOT NULL,
    capacidad INT NOT NULL,
    tipo_aula VARCHAR(15) NOT NULL CHECK(tipo_aula IN('salon', 'laboratorio', 'auditorio')),
    estado VARCHAR(15) NOT NULL CHECK(estado IN('disponible', 'mantenimiento', 'fuera de servicio')),
    id_sede INT NOT NULL,
    FOREIGN KEY (id_sede) REFERENCES Sede(id_sede)
);

CREATE TABLE Cargo (
    id_cargo INT IDENTITY(1,1) PRIMARY KEY,
    nombre_cargo VARCHAR(50) NOT NULL,
    descripcion TEXT NOT NULL,
    salario DECIMAL(10,2) NOT NULL
);

CREATE TABLE EmpleadoAdministrativo (
    id_empleado INT IDENTITY(1,1) PRIMARY KEY,
    codigo_empleado VARCHAR(11) UNIQUE NOT NULL, 
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    documento_identidad VARCHAR(15) UNIQUE NOT NULL,
    tipo_documento VARCHAR(15) NOT NULL CHECK(tipo_documento IN ('DNI', 'pasaporte')),
    email_personal VARCHAR(100),
    email_institucional VARCHAR(100), 
    telefono VARCHAR(15),
    direccion VARCHAR(200),
    sexo CHAR(1) NOT NULL CHECK(sexo IN('M', 'F')),
    fecha_nacimiento DATE NOT NULL,
    fecha_vinculacion DATE NOT NULL,
    estado VARCHAR(15) DEFAULT 'activo' CHECK (estado IN ('activo', 'inactivo', 'licencia')),
    id_cargo INT NOT NULL,
    id_departamento INT,
	id_sede INT NOT NULL,
    FOREIGN KEY (id_cargo) REFERENCES Cargo(id_cargo),
    FOREIGN KEY (id_departamento) REFERENCES Departamento(id_departamento)
	FOREIGN KEY(id_sede) REFERENCES Sede(id_sede)
);

CREATE TABLE Docente (
    id_docente INT IDENTITY(1,1) PRIMARY KEY,
    codigo_docente VARCHAR(10) UNIQUE NOT NULL,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    documento_identidad VARCHAR(15) UNIQUE NOT NULL,
    tipo_documento VARCHAR(15) NOT NULL CHECK(tipo_documento IN ('DNI', 'pasaporte')),
    email_personal VARCHAR(100),
    email_institucional VARCHAR(100), 
    telefono VARCHAR(15),
    direccion VARCHAR(200),
    sexo VARCHAR(1) NOT NULL CHECK (sexo IN ('M', 'F')),
    fecha_nacimiento DATE,
    titulo_academico VARCHAR(100) NOT NULL,
    especializacion VARCHAR(100),
    tipo_contrato VARCHAR(15) NOT NULL CHECK (tipo_contrato IN ('temporal', 'indefinido')),
    fecha_vinculacion DATE NOT NULL,
    estado VARCHAR(15) DEFAULT 'activo' CHECK (estado IN ('activo', 'inactivo', 'licencia')),
    id_departamento INT,
	id_sede INT NOT NULL,
    FOREIGN KEY (id_departamento) REFERENCES Departamento(id_departamento)  
	FOREIGN KEY(id_sede) REFERENCES Sede(id_sede)
);

CREATE TABLE Decano (
    id_decano INT IDENTITY(1,1) PRIMARY KEY,
    fecha_nombramiento DATE NOT NULL,
    fecha_fin_periodo DATE,
    estado VARCHAR(15) DEFAULT 'activo' CHECK(estado IN ('activo', 'inactivo')),
    id_docente INT NOT NULL,
    id_facultad INT NOT NULL,
    FOREIGN KEY (id_docente) REFERENCES Docente(id_docente),
    FOREIGN KEY (id_facultad) REFERENCES Facultad(id_facultad)
);

CREATE TABLE Estudiante (
    id_estudiante INT IDENTITY(1000,1) PRIMARY KEY,
    codigo_estudiante CHAR(10) UNIQUE NOT NULL,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    documento_identidad CHAR(15) UNIQUE NOT NULL,
    tipo_documento VARCHAR(15) NOT NULL CHECK(tipo_documento IN ('DNI', 'pasaporte')),
    fecha_nacimiento DATE NOT NULL,
    sexo CHAR(1) NOT NULL CHECK(sexo IN ('M', 'F')), 
    email_personal VARCHAR(100),
    email_institucional VARCHAR(100), 
    telefono VARCHAR(15),
    direccion VARCHAR(200),
    estado VARCHAR(15) DEFAULT 'activo' CHECK (estado IN ('activo', 'inactivo', 'graduado', 'retirado', 'suspendido')),
    fecha_ingreso DATE NOT NULL,
    tipo_estudiante VARCHAR(15) NOT NULL CHECK (tipo_estudiante IN ('pregrado', 'posgrado')),
    id_carrera INT NOT NULL,
    id_sede INT NOT NULL, -- Nueva relación directa
    FOREIGN KEY (id_carrera) REFERENCES Carrera(id_carrera),
    FOREIGN KEY (id_sede) REFERENCES Sede(id_sede)
);

CREATE TABLE PeriodoAcademico (
    id_periodo INT IDENTITY(1,1) PRIMARY KEY,
    nombre_periodo VARCHAR(20) UNIQUE NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    tipo_periodo VARCHAR(15) NOT NULL CHECK(tipo_periodo IN ('regular', 'verano')),
    estado VARCHAR(15) DEFAULT 'programado' CHECK (estado IN ('programado', 'activo', 'cerrado'))
);

CREATE TABLE Curso (
    id_curso INT IDENTITY(1,1) PRIMARY KEY,
    codigo_curso VARCHAR(15) UNIQUE NOT NULL,
    nombre_curso VARCHAR(100) NOT NULL,
    creditos INT NOT NULL,
    horas_teoricas INT NOT NULL,
    horas_practicas INT NOT NULL,
    semestre_sugerido INT,
    estado VARCHAR(15) DEFAULT 'activo' CHECK (estado IN ('activo', 'inactivo')),
    id_departamento INT NOT NULL,
    FOREIGN KEY (id_departamento) REFERENCES Departamento(id_departamento)
);

CREATE TABLE Seccion (
    id_seccion INT IDENTITY(1,1) PRIMARY KEY,
    numero_seccion VARCHAR(10) NOT NULL,
    cupo_maximo INT NOT NULL,
    cupo_actual INT DEFAULT 0,
    estado VARCHAR(15) DEFAULT 'abierta' CHECK (estado IN ('abierta', 'cerrada', 'cancelada')),
    id_curso INT NOT NULL,
    id_periodo INT NOT NULL,
    id_docente INT NOT NULL,
    FOREIGN KEY (id_curso) REFERENCES Curso(id_curso),
    FOREIGN KEY (id_periodo) REFERENCES PeriodoAcademico(id_periodo),
    FOREIGN KEY (id_docente) REFERENCES Docente(id_docente),
    CONSTRAINT unica_seccion_periodo_curso UNIQUE (id_curso, id_periodo, numero_seccion)
);

CREATE TABLE Horario (
    id_horario INT IDENTITY(1,1) PRIMARY KEY,
    dia_semana VARCHAR(15) NOT NULL CHECK(dia_semana IN ('lunes', 'martes', 'miercoles', 'jueves', 'viernes', 'sabado', 'domingo')),
    hora_inicio TIME NOT NULL,
    hora_fin TIME NOT NULL,
    tipo_actividad VARCHAR(15) DEFAULT 'clase' CHECK (tipo_actividad IN ('clase', 'laboratorio', 'examen', 'tutoria')),
    id_seccion INT NOT NULL,
    id_aula INT NOT NULL,
    FOREIGN KEY (id_seccion) REFERENCES Seccion(id_seccion),
    FOREIGN KEY (id_aula) REFERENCES Aula(id_aula)
);

CREATE TABLE Matricula (
    id_matricula INT IDENTITY(1,1) PRIMARY KEY,
    fecha_matricula DATE NOT NULL,
    estado VARCHAR(15) DEFAULT 'activa' CHECK (estado IN ('activa', 'cancelada', 'aplazada')),
    tipo_matricula VARCHAR(15) NOT NULL CHECK (tipo_matricula IN ('primera vez', 'renovacion', 'reingreso')),
    id_estudiante INT NOT NULL,
    id_periodo INT NOT NULL,
    FOREIGN KEY (id_estudiante) REFERENCES Estudiante(id_estudiante),
    FOREIGN KEY (id_periodo) REFERENCES PeriodoAcademico(id_periodo),
    CONSTRAINT unica_matricula_estudiante_periodo UNIQUE (id_estudiante, id_periodo)
);

CREATE TABLE MatriculaSeccion (
    id_matricula_seccion INT IDENTITY(1,1) PRIMARY KEY,
    fecha_inscripcion DATE NOT NULL,
    estado VARCHAR(15) DEFAULT 'inscrito' CHECK (estado IN ('inscrito', 'retirado', 'transferido')),
    id_matricula INT NOT NULL,
    id_seccion INT NOT NULL,
    FOREIGN KEY (id_matricula) REFERENCES Matricula(id_matricula),
    FOREIGN KEY (id_seccion) REFERENCES Seccion(id_seccion),
    CONSTRAINT unica_matricula_seccion UNIQUE (id_matricula, id_seccion)
);

CREATE TABLE Calificacion (
    id_calificacion INT IDENTITY(1,1) PRIMARY KEY,
    nota_parcial1 DECIMAL(4,2),
    nota_parcial2 DECIMAL(4,2),
    nota_parcial3 DECIMAL(4,2),
    nota_final DECIMAL(4,2),
    fecha_calificacion DATE,
    observaciones TEXT,
    estado VARCHAR(15) DEFAULT 'en proceso' CHECK (estado IN('en proceso', 'aprobado', 'reprobado', 'pendiente')),
    id_matricula_seccion INT NOT NULL,
    FOREIGN KEY (id_matricula_seccion) REFERENCES MatriculaSeccion(id_matricula_seccion)
);

CREATE TABLE Asistencia (
    id_asistencia INT IDENTITY(1,1) PRIMARY KEY,
    fecha DATE NOT NULL,
    estado VARCHAR(15) NOT NULL CHECK(estado IN('presente', 'ausente', 'tardanza', 'justificado')),
    observaciones TEXT,
    id_matricula_seccion INT NOT NULL,
    id_horario INT NOT NULL,
    FOREIGN KEY (id_matricula_seccion) REFERENCES MatriculaSeccion(id_matricula_seccion),
    FOREIGN KEY (id_horario) REFERENCES Horario(id_horario),
    CONSTRAINT unica_asistencia_fecha UNIQUE (id_matricula_seccion, id_horario, fecha)
);

CREATE TABLE Pago (
    id_pago INT IDENTITY(1,1) PRIMARY KEY,
    monto DECIMAL(10,2) NOT NULL,
    fecha_pago DATE NOT NULL,
    metodo_pago VARCHAR(20) NOT NULL CHECK(metodo_pago IN('efectivo', 'tarjeta debito', 'tarjeta credito', 'transferencia', 'deposito')),
    concepto VARCHAR(20) NOT NULL CHECK(concepto IN ('matricula', 'mensualidad', 'certificado', 'constancia', 'derecho grado', 'multa', 'otros')),
    estado VARCHAR(15) DEFAULT 'pendiente' CHECK (estado IN ('pagado', 'pendiente', 'anulado', 'devuelto')),
    numero_recibo VARCHAR(20) UNIQUE,
    descripcion TEXT,
    id_estudiante INT NOT NULL,
    id_periodo INT,
    id_matricula INT,
    FOREIGN KEY (id_estudiante) REFERENCES Estudiante(id_estudiante),
    FOREIGN KEY (id_periodo) REFERENCES PeriodoAcademico(id_periodo),
    FOREIGN KEY (id_matricula) REFERENCES Matricula(id_matricula)
);

CREATE TABLE ServicioEstudiantil (
    id_servicio INT IDENTITY(1,1) PRIMARY KEY,
    nombre_servicio VARCHAR(100) NOT NULL,
    descripcion TEXT,
    tipo_servicio VARCHAR(20) NOT NULL CHECK(tipo_servicio IN ('psicologia', 'medicina', 'deportes', 'biblioteca', 'bienestar', 'orientacion', 'becas')),
    horario_atencion VARCHAR(100),
    estado VARCHAR(15) DEFAULT 'activo' CHECK (estado IN ('activo', 'inactivo', 'temporal')),
    id_sede INT NOT NULL,
    FOREIGN KEY (id_sede) REFERENCES Sede(id_sede)
);

CREATE TABLE Evento (
    id_evento INT IDENTITY(1,1) PRIMARY KEY,
    nombre_evento VARCHAR(150) NOT NULL,
    descripcion TEXT,
    fecha_inicio DATETIME NOT NULL,
    fecha_fin DATETIME NOT NULL,
    tipo_evento VARCHAR(15) NOT NULL CHECK(tipo_evento IN ('academico', 'cultural', 'deportivo', 'cientifico', 'social', 'graduacion')),
    estado VARCHAR(15) DEFAULT 'programado' CHECK (estado IN ('programado', 'en curso', 'realizado', 'cancelado', 'aplazado')),
    cupo_maximo INT,
    costo DECIMAL(10,2) DEFAULT 0.00,
    id_aula INT,
    id_docente INT NULL,
    id_empleado INT NULL,
    FOREIGN KEY (id_aula) REFERENCES Aula(id_aula),
    FOREIGN KEY (id_docente) REFERENCES Docente(id_docente),
    FOREIGN KEY (id_empleado) REFERENCES EmpleadoAdministrativo(id_empleado),
    CHECK (
        (id_docente IS NOT NULL AND id_empleado IS NULL)
        OR (id_docente IS NULL AND id_empleado IS NOT NULL)
    )
);
GO





--INSERTS PARA TODAS LAS TABLAS


insert into Sede(direccion, ciudad, telefono, tipo_sede)values
('Av Simón Bolivar nro 145', 'Ica', '987654321', 'regional'),
('Calle los arandanos', 'Cañete', '987654322', 'regional'),
('Jiron cruz roja nro 456', 'Pisco', '987654323', 'regional'),
('Av Perú', 'Chinca', '987654324', 'principal'),
('Av Mariscal Caseres nro 890', 'Nasca', '987654325', 'regional');

INSERT INTO Facultad (nombre_facultad, codigo_facultad, descripcion, id_sede) VALUES
-- Sede 1
('Facultad de Ingeniería Civil', 'INGCIV-01', 'Especializada en formación en ingeniería civil.', 1),
('Facultad de Ingeniería de Sistemas', 'INGSIS-01', 'Enfocada en desarrollo de software y sistemas.', 1),
('Facultad de Ingeniería Mecánica', 'INGMEC-01', 'Enfocada en diseño y mantenimiento mecánico.', 1),
('Facultad de Arquitectura', 'ARQ-01', 'Diseño arquitectónico y urbanismo.', 1),
('Facultad de Medicina', 'MED-01', 'Ciencias médicas y de la salud.', 1),
('Facultad de Derecho', 'DER-01', 'Formación jurídica y leyes.', 1),
('Facultad de Ciencias Económicas', 'ECO-01', 'Economía, finanzas y negocios.', 1),
('Facultad de Ciencias Sociales', 'SOC-01', 'Sociología, psicología y trabajo social.', 1),
('Facultad de Educación', 'EDU-01', 'Formación docente y pedagogía.', 1),
('Facultad de Artes', 'ART-01', 'Bellas artes, música y diseño.', 1),

-- Sede 2
('Facultad de Ingeniería Civil', 'INGCIV-02', 'Especializada en formación en ingeniería civil.', 2),
('Facultad de Ingeniería de Sistemas', 'INGSIS-02', 'Enfocada en desarrollo de software y sistemas.', 2),
('Facultad de Ingeniería Mecánica', 'INGMEC-02', 'Enfocada en diseño y mantenimiento mecánico.', 2),
('Facultad de Arquitectura', 'ARQ-02', 'Diseño arquitectónico y urbanismo.', 2),
('Facultad de Medicina', 'MED-02', 'Ciencias médicas y de la salud.', 2),
('Facultad de Derecho', 'DER-02', 'Formación jurídica y leyes.', 2),
('Facultad de Ciencias Económicas', 'ECO-02', 'Economía, finanzas y negocios.', 2),
('Facultad de Ciencias Sociales', 'SOC-02', 'Sociología, psicología y trabajo social.', 2),
('Facultad de Educación', 'EDU-02', 'Formación docente y pedagogía.', 2),
('Facultad de Artes', 'ART-02', 'Bellas artes, música y diseño.', 2),

-- Sede 3
('Facultad de Ingeniería Civil', 'INGCIV-03', 'Especializada en formación en ingeniería civil.', 3),
('Facultad de Ingeniería de Sistemas', 'INGSIS-03', 'Enfocada en desarrollo de software y sistemas.', 3),
('Facultad de Ingeniería Mecánica', 'INGMEC-03', 'Enfocada en diseño y mantenimiento mecánico.', 3),
('Facultad de Arquitectura', 'ARQ-03', 'Diseño arquitectónico y urbanismo.', 3),
('Facultad de Medicina', 'MED-03', 'Ciencias médicas y de la salud.', 3),
('Facultad de Derecho', 'DER-03', 'Formación jurídica y leyes.', 3),
('Facultad de Ciencias Económicas', 'ECO-03', 'Economía, finanzas y negocios.', 3),
('Facultad de Ciencias Sociales', 'SOC-03', 'Sociología, psicología y trabajo social.', 3),
('Facultad de Educación', 'EDU-03', 'Formación docente y pedagogía.', 3),
('Facultad de Artes', 'ART-03', 'Bellas artes, música y diseño.', 3),

-- Sede 4
('Facultad de Ingeniería Civil', 'INGCIV-04', 'Especializada en formación en ingeniería civil.', 4),
('Facultad de Ingeniería de Sistemas', 'INGSIS-04', 'Enfocada en desarrollo de software y sistemas.', 4),
('Facultad de Ingeniería Mecánica', 'INGMEC-04', 'Enfocada en diseño y mantenimiento mecánico.', 4),
('Facultad de Arquitectura', 'ARQ-04', 'Diseño arquitectónico y urbanismo.', 4),
('Facultad de Medicina', 'MED-04', 'Ciencias médicas y de la salud.', 4),
('Facultad de Derecho', 'DER-04', 'Formación jurídica y leyes.', 4),
('Facultad de Ciencias Económicas', 'ECO-04', 'Economía, finanzas y negocios.', 4),
('Facultad de Ciencias Sociales', 'SOC-04', 'Sociología, psicología y trabajo social.', 4),
('Facultad de Educación', 'EDU-04', 'Formación docente y pedagogía.', 4),
('Facultad de Artes', 'ART-04', 'Bellas artes, música y diseño.', 4),

-- Sede 5
('Facultad de Ingeniería Civil', 'INGCIV-05', 'Especializada en formación en ingeniería civil.', 5),
('Facultad de Ingeniería de Sistemas', 'INGSIS-05', 'Enfocada en desarrollo de software y sistemas.', 5),
('Facultad de Ingeniería Mecánica', 'INGMEC-05', 'Enfocada en diseño y mantenimiento mecánico.', 5),
('Facultad de Arquitectura', 'ARQ-05', 'Diseño arquitectónico y urbanismo.', 5),
('Facultad de Medicina', 'MED-05', 'Ciencias médicas y de la salud.', 5),
('Facultad de Derecho', 'DER-05', 'Formación jurídica y leyes.', 5),
('Facultad de Ciencias Económicas', 'ECO-05', 'Economía, finanzas y negocios.', 5),
('Facultad de Ciencias Sociales', 'SOC-05', 'Sociología, psicología y trabajo social.', 5),
('Facultad de Educación', 'EDU-05', 'Formación docente y pedagogía.', 5),
('Facultad de Artes', 'ART-05', 'Bellas artes, música y diseño.', 5);


INSERT INTO Departamento (nombre_departamento, descripcion, id_facultad) VALUES

('Departamento de Estructuras', 'Investigación y docencia en estructuras civiles.', 1),
('Departamento de Hidráulica', 'Estudios de hidráulica y recursos hídricos.', 1),
('Departamento de Geotecnia', 'Especializado en suelos y cimentaciones.', 1),

('Departamento de Programación', 'Docencia en lenguajes y desarrollo de software.', 2),
('Departamento de Redes', 'Enfocado en redes y telecomunicaciones.', 2),
('Departamento de Inteligencia Artificial', 'IA y aprendizaje automático.', 2),

('Departamento de Termodinámica', 'Especializado en energía y calor.', 3),
('Departamento de Diseño Mecánico', 'Diseño de piezas y maquinaria.', 3),
('Departamento de Materiales', 'Estudio de materiales y resistencia.', 3),

('Departamento de Diseño Arquitectónico', 'Diseño de edificaciones y espacios.', 4),
('Departamento de Urbanismo', 'Planificación de ciudades y comunidades.', 4),
('Departamento de Historia del Arte', 'Estudio del arte y arquitectura.', 4),

('Departamento de Cirugía', 'Formación quirúrgica.', 5),
('Departamento de Medicina Interna', 'Atención y diagnóstico médico.', 5),
('Departamento de Pediatría', 'Salud infantil y adolescencia.', 5),

('Departamento de Derecho Penal', 'Especializado en legislación penal.', 6),
('Departamento de Derecho Civil', 'Leyes civiles y contratos.', 6),
('Departamento de Derecho Constitucional', 'Normas y constitución.', 6),

('Departamento de Economía', 'Análisis económico y teoría.', 7),
('Departamento de Finanzas', 'Gestión financiera y bancaria.', 7),
('Departamento de Contabilidad', 'Normas y prácticas contables.', 7),

('Departamento de Psicología', 'Estudios del comportamiento humano.', 8),
('Departamento de Sociología', 'Investigación social y cultural.', 8),
('Departamento de Trabajo Social', 'Intervención social y comunitaria.', 8),

('Departamento de Pedagogía', 'Teorías y prácticas educativas.', 9),
('Departamento de Didáctica', 'Métodos de enseñanza.', 9),
('Departamento de Orientación Educativa', 'Asesoría y orientación escolar.', 9),

('Departamento de Pintura', 'Técnicas y teoría de pintura.', 10),
('Departamento de Música', 'Interpretación y composición musical.', 10),
('Departamento de Diseño Gráfico', 'Diseño digital y comunicación visual.', 10),

-- Facultad 11 a 20: repetimos patrón con ids cambiados
('Departamento de Estructuras', 'Investigación y docencia en estructuras civiles.', 11),
('Departamento de Hidráulica', 'Estudios de hidráulica y recursos hídricos.', 11),
('Departamento de Geotecnia', 'Especializado en suelos y cimentaciones.', 11),

('Departamento de Programación', 'Docencia en lenguajes y desarrollo de software.', 12),
('Departamento de Redes', 'Enfocado en redes y telecomunicaciones.', 12),
('Departamento de Inteligencia Artificial', 'IA y aprendizaje automático.', 12),

('Departamento de Termodinámica', 'Especializado en energía y calor.', 13),
('Departamento de Diseño Mecánico', 'Diseño de piezas y maquinaria.', 13),
('Departamento de Materiales', 'Estudio de materiales y resistencia.', 13),

('Departamento de Diseño Arquitectónico', 'Diseño de edificaciones y espacios.', 14),
('Departamento de Urbanismo', 'Planificación de ciudades y comunidades.', 14),
('Departamento de Historia del Arte', 'Estudio del arte y arquitectura.', 14),

('Departamento de Cirugía', 'Formación quirúrgica.', 15),
('Departamento de Medicina Interna', 'Atención y diagnóstico médico.', 15),
('Departamento de Pediatría', 'Salud infantil y adolescencia.', 15),

('Departamento de Derecho Penal', 'Especializado en legislación penal.', 16),
('Departamento de Derecho Civil', 'Leyes civiles y contratos.', 16),
('Departamento de Derecho Constitucional', 'Normas y constitución.', 16),

('Departamento de Economía', 'Análisis económico y teoría.', 17),
('Departamento de Finanzas', 'Gestión financiera y bancaria.', 17),
('Departamento de Contabilidad', 'Normas y prácticas contables.', 17),

('Departamento de Psicología', 'Estudios del comportamiento humano.', 18),
('Departamento de Sociología', 'Investigación social y cultural.', 18),
('Departamento de Trabajo Social', 'Intervención social y comunitaria.', 18),

('Departamento de Pedagogía', 'Teorías y prácticas educativas.', 19),
('Departamento de Didáctica', 'Métodos de enseñanza.', 19),
('Departamento de Orientación Educativa', 'Asesoría y orientación escolar.', 19),

('Departamento de Pintura', 'Técnicas y teoría de pintura.', 20),
('Departamento de Música', 'Interpretación y composición musical.', 20),
('Departamento de Diseño Gráfico', 'Diseño digital y comunicación visual.', 20);




INSERT INTO Carrera(nombre_carrera, duracion_anios, titulo_otorgado, modalidad, id_facultad) VALUES
-- Carreras en TODAS las sedes (15)
('Medicina', 6, 'Médico Cirujano', 'Presencial', 1),
('Medicina', 6, 'Médico Cirujano', 'Presencial', 11),
('Medicina', 6, 'Médico Cirujano', 'Presencial', 21),
('Medicina', 6, 'Médico Cirujano', 'Presencial', 31),
('Medicina', 6, 'Médico Cirujano', 'Presencial', 41),

('Ingeniería de Sistemas', 5, 'Ingeniero de Sistemas', 'Presencial', 2),
('Ingeniería de Sistemas', 5, 'Ingeniero de Sistemas', 'Presencial', 12),
('Ingeniería de Sistemas', 5, 'Ingeniero de Sistemas', 'Presencial', 22),
('Ingeniería de Sistemas', 5, 'Ingeniero de Sistemas', 'Presencial', 32),
('Ingeniería de Sistemas', 5, 'Ingeniero de Sistemas', 'Presencial', 42),

('Administración de Empresas', 4, 'Licenciado en Administración', 'Virtual', 3),
('Administración de Empresas', 4, 'Licenciado en Administración', 'Virtual', 13),
('Administración de Empresas', 4, 'Licenciado en Administración', 'Virtual', 23),
('Administración de Empresas', 4, 'Licenciado en Administración', 'Virtual', 33),
('Administración de Empresas', 4, 'Licenciado en Administración', 'Virtual', 43),

('Enfermería', 4, 'Licenciado en Enfermería', 'Presencial', 4),
('Enfermería', 4, 'Licenciado en Enfermería', 'Presencial', 14),
('Enfermería', 4, 'Licenciado en Enfermería', 'Presencial', 24),
('Enfermería', 4, 'Licenciado en Enfermería', 'Presencial', 34),
('Enfermería', 4, 'Licenciado en Enfermería', 'Presencial', 44),

('Psicología', 5, 'Licenciado en Psicología', 'Semipresencial', 5),
('Psicología', 5, 'Licenciado en Psicología', 'Semipresencial', 15),
('Psicología', 5, 'Licenciado en Psicología', 'Semipresencial', 25),
('Psicología', 5, 'Licenciado en Psicología', 'Semipresencial', 35),
('Psicología', 5, 'Licenciado en Psicología', 'Semipresencial', 45),

('Contabilidad', 4, 'Contador Público', 'Virtual', 6),
('Contabilidad', 4, 'Contador Público', 'Virtual', 16),
('Contabilidad', 4, 'Contador Público', 'Virtual', 26),
('Contabilidad', 4, 'Contador Público', 'Virtual', 36),
('Contabilidad', 4, 'Contador Público', 'Virtual', 46),

('Derecho', 5, 'Abogado', 'Presencial', 7),
('Derecho', 5, 'Abogado', 'Presencial', 17),
('Derecho', 5, 'Abogado', 'Presencial', 27),
('Derecho', 5, 'Abogado', 'Presencial', 37),
('Derecho', 5, 'Abogado', 'Presencial', 47),

('Educación Inicial', 4, 'Licenciado en Educación Inicial', 'Semipresencial', 8),
('Educación Inicial', 4, 'Licenciado en Educación Inicial', 'Semipresencial', 18),
('Educación Inicial', 4, 'Licenciado en Educación Inicial', 'Semipresencial', 28),
('Educación Inicial', 4, 'Licenciado en Educación Inicial', 'Semipresencial', 38),
('Educación Inicial', 4, 'Licenciado en Educación Inicial', 'Semipresencial', 48),

('Arquitectura', 5, 'Arquitecto', 'Presencial', 9),
('Arquitectura', 5, 'Arquitecto', 'Presencial', 19),
('Arquitectura', 5, 'Arquitecto', 'Presencial', 29),
('Arquitectura', 5, 'Arquitecto', 'Presencial', 39),
('Arquitectura', 5, 'Arquitecto', 'Presencial', 49),

-- Carreras en 3 sedes (15)
('Ingeniería Civil', 5, 'Ingeniero Civil', 'Presencial', 1),
('Ingeniería Civil', 5, 'Ingeniero Civil', 'Presencial', 11),
('Ingeniería Civil', 5, 'Ingeniero Civil', 'Presencial', 21),

('Marketing', 4, 'Licenciado en Marketing', 'Virtual', 13),
('Marketing', 4, 'Licenciado en Marketing', 'Virtual', 23),
('Marketing', 4, 'Licenciado en Marketing', 'Virtual', 33),

('Turismo y Hotelería', 4, 'Licenciado en Turismo', 'Semipresencial', 6),
('Turismo y Hotelería', 4, 'Licenciado en Turismo', 'Semipresencial', 16),
('Turismo y Hotelería', 4, 'Licenciado en Turismo', 'Semipresencial', 26),

('Ingeniería Mecánica', 5, 'Ingeniero Mecánico', 'Presencial', 2),
('Ingeniería Mecánica', 5, 'Ingeniero Mecánico', 'Presencial', 12),
('Ingeniería Mecánica', 5, 'Ingeniero Mecánico', 'Presencial', 22),

('Ciencias Políticas', 5, 'Licenciado en Ciencias Políticas', 'Presencial', 7),
('Ciencias Políticas', 5, 'Licenciado en Ciencias Políticas', 'Presencial', 17),
('Ciencias Políticas', 5, 'Licenciado en Ciencias Políticas', 'Presencial', 27),

-- Carreras en 2 sedes (10)
('Ingeniería Eléctrica', 5, 'Ingeniero Electricista', 'Presencial', 3),
('Ingeniería Eléctrica', 5, 'Ingeniero Electricista', 'Presencial', 13),

('Trabajo Social', 4, 'Licenciado en Trabajo Social', 'Semipresencial', 8),
('Trabajo Social', 4, 'Licenciado en Trabajo Social', 'Semipresencial', 18),

('Biología', 4, 'Licenciado en Biología', 'Presencial', 5),
('Biología', 4, 'Licenciado en Biología', 'Presencial', 15),

('Relaciones Internacionales', 4, 'Licenciado en Relaciones Internacionales', 'Virtual', 7),
('Relaciones Internacionales', 4, 'Licenciado en Relaciones Internacionales', 'Virtual', 17),

('Diseño Gráfico', 4, 'Licenciado en Diseño Gráfico', 'Virtual', 9),
('Diseño Gráfico', 4, 'Licenciado en Diseño Gráfico', 'Virtual', 19),

-- Carreras en 1 sede (10)
('Ingeniería Naval', 5, 'Ingeniero Naval', 'Presencial', 21),
('Ingeniería en Energías Renovables', 5, 'Ingeniero en Energías Renovables', 'Presencial', 31),
('Gastronomía', 3, 'Chef Profesional', 'Presencial', 41),
('Ingeniería en Inteligencia Artificial', 5, 'Ingeniero en IA', 'Virtual', 11),
('Nanotecnología', 5, 'Licenciado en Nanotecnología', 'Presencial', 1),
('Física', 4, 'Licenciado en Física', 'Presencial', 12),
('Química', 4, 'Licenciado en Química', 'Presencial', 13),
('Historia', 4, 'Licenciado en Historia', 'Virtual', 14),
('Arte y Diseño', 4, 'Licenciado en Arte y Diseño', 'Virtual', 15),
('Pedagogía Musical', 4, 'Licenciado en Pedagogía Musical', 'Semipresencial', 16);



INSERT INTO Aula (codigo_aula, capacidad, tipo_aula, estado, id_sede) VALUES
('S101', 15, 'laboratorio', 'disponible', 1),
('S102', 24, 'salon', 'disponible', 1),
('S103', 17, 'laboratorio', 'disponible', 1),
('S104', 22, 'salon', 'disponible', 1),
('S105', 20, 'salon', 'disponible', 1),
('S106', 28, 'laboratorio', 'disponible', 1),
('S107', 45, 'salon', 'mantenimiento', 1),
('S108', 20, 'laboratorio', 'disponible', 1),
('S109', 24, 'salon', 'disponible', 1),
('S110', 18, 'laboratorio', 'disponible', 1),
('S111', 47, 'salon', 'disponible', 1),
('S112', 21, 'salon', 'disponible', 1),
('S113', 49, 'salon', 'disponible', 1),
('S114', 46, 'salon', 'disponible', 1),
('S115', 192, 'auditorio', 'disponible', 1),
('S116', 16, 'laboratorio', 'disponible', 1),
('S117', 17, 'laboratorio', 'mantenimiento', 1),
('S118', 197, 'auditorio', 'disponible', 1),
('S119', 26, 'laboratorio', 'disponible', 1),
('S120', 41, 'salon', 'disponible', 1),
('S121', 265, 'auditorio', 'disponible', 1),
('S122', 22, 'laboratorio', 'disponible', 1),
('S123', 49, 'salon', 'disponible', 1),
('S124', 41, 'salon', 'disponible', 1),
('S125', 16, 'laboratorio', 'disponible', 1),
('S126', 30, 'salon', 'disponible', 1),
('S127', 49, 'salon', 'mantenimiento', 1),
('S128', 180, 'auditorio', 'disponible', 1),
('S129', 48, 'salon', 'mantenimiento', 1),
('S130', 28, 'salon', 'disponible', 1),
('S131', 23, 'laboratorio', 'disponible', 1),
('S132', 38, 'salon', 'disponible', 1),
('S133', 24, 'salon', 'disponible', 1),
('S134', 21, 'salon', 'mantenimiento', 1),
('S135', 25, 'salon', 'disponible', 1),
('S136', 22, 'salon', 'disponible', 1),
('S137', 34, 'salon', 'disponible', 1),
('S138', 102, 'auditorio', 'disponible', 1),
('S139', 48, 'salon', 'disponible', 1),
('S140', 40, 'salon', 'disponible', 1),
('S141', 25, 'salon', 'disponible', 1),
('S142', 284, 'auditorio', 'disponible', 1),
('S143', 25, 'salon', 'disponible', 1),
('S144', 40, 'salon', 'disponible', 1),
('S145', 21, 'laboratorio', 'disponible', 1),
('S146', 15, 'laboratorio', 'disponible', 1),
('S147', 23, 'salon', 'mantenimiento', 1),
('S148', 178, 'auditorio', 'disponible', 1),
('S149', 38, 'salon', 'mantenimiento', 1),
('S150', 35, 'salon', 'disponible', 1),
('S201', 236, 'auditorio', 'disponible', 2),
('S202', 35, 'salon', 'mantenimiento', 2),
('S203', 36, 'salon', 'mantenimiento', 2),
('S204', 26, 'salon', 'mantenimiento', 2),
('S205', 21, 'laboratorio', 'disponible', 2),
('S206', 41, 'salon', 'disponible', 2),
('S207', 36, 'salon', 'disponible', 2),
('S208', 22, 'salon', 'disponible', 2),
('S209', 27, 'salon', 'disponible', 2),
('S210', 42, 'salon', 'disponible', 2),
('S211', 48, 'salon', 'disponible', 2),
('S212', 36, 'salon', 'disponible', 2),
('S213', 21, 'laboratorio', 'disponible', 2),
('S214', 30, 'laboratorio', 'disponible', 2),
('S215', 33, 'salon', 'disponible', 2),
('S216', 33, 'salon', 'disponible', 2),
('S217', 47, 'salon', 'disponible', 2),
('S218', 18, 'laboratorio', 'disponible', 2),
('S219', 18, 'laboratorio', 'disponible', 2),
('S220', 34, 'salon', 'disponible', 2),
('S221', 34, 'salon', 'disponible', 2),
('S222', 213, 'auditorio', 'disponible', 2),
('S223', 125, 'auditorio', 'disponible', 2),
('S224', 103, 'auditorio', 'fuera de servicio', 2),
('S225', 160, 'auditorio', 'disponible', 2),
('S226', 26, 'salon', 'mantenimiento', 2),
('S227', 142, 'auditorio', 'disponible', 2),
('S228', 167, 'auditorio', 'mantenimiento', 2),
('S229', 24, 'laboratorio', 'disponible', 2),
('S230', 300, 'auditorio', 'disponible', 2),
('S231', 19, 'laboratorio', 'disponible', 2),
('S232', 21, 'salon', 'disponible', 2),
('S233', 43, 'salon', 'disponible', 2),
('S234', 35, 'salon', 'disponible', 2),
('S235', 140, 'auditorio', 'disponible', 2),
('S236', 47, 'salon', 'disponible', 2),
('S237', 41, 'salon', 'mantenimiento', 2),
('S238', 50, 'salon', 'mantenimiento', 2),
('S239', 39, 'salon', 'disponible', 2),
('S240', 41, 'salon', 'disponible', 2),
('S241', 49, 'salon', 'disponible', 2),
('S242', 25, 'laboratorio', 'disponible', 2),
('S243', 41, 'salon', 'disponible', 2),
('S244', 49, 'salon', 'disponible', 2),
('S245', 34, 'salon', 'disponible', 2),
('S246', 23, 'salon', 'disponible', 2),
('S247', 28, 'salon', 'disponible', 2),
('S248', 22, 'salon', 'mantenimiento', 2),
('S249', 25, 'salon', 'disponible', 2),
('S250', 29, 'salon', 'disponible', 2),
('S301', 267, 'auditorio', 'disponible', 3),
('S302', 24, 'laboratorio', 'mantenimiento', 3),
('S303', 48, 'salon', 'disponible', 3),
('S304', 23, 'salon', 'disponible', 3),
('S305', 29, 'salon', 'disponible', 3),
('S306', 21, 'laboratorio', 'disponible', 3),
('S307', 229, 'auditorio', 'disponible', 3),
('S308', 113, 'auditorio', 'disponible', 3),
('S309', 28, 'salon', 'disponible', 3),
('S310', 24, 'salon', 'disponible', 3),
('S311', 43, 'salon', 'disponible', 3),
('S312', 15, 'laboratorio', 'disponible', 3),
('S313', 276, 'auditorio', 'mantenimiento', 3),
('S314', 46, 'salon', 'disponible', 3),
('S315', 33, 'salon', 'disponible', 3),
('S316', 48, 'salon', 'mantenimiento', 3),
('S317', 110, 'auditorio', 'mantenimiento', 3),
('S318', 27, 'salon', 'disponible', 3),
('S319', 37, 'salon', 'mantenimiento', 3),
('S320', 39, 'salon', 'disponible', 3),
('S321', 160, 'auditorio', 'mantenimiento', 3),
('S322', 145, 'auditorio', 'mantenimiento', 3),
('S323', 43, 'salon', 'mantenimiento', 3),
('S324', 28, 'laboratorio', 'disponible', 3),
('S325', 163, 'auditorio', 'disponible', 3),
('S326', 18, 'laboratorio', 'disponible', 3),
('S327', 35, 'salon', 'disponible', 3),
('S328', 29, 'laboratorio', 'disponible', 3),
('S329', 22, 'laboratorio', 'disponible', 3),
('S330', 27, 'laboratorio', 'disponible', 3),
('S331', 297, 'auditorio', 'disponible', 3),
('S332', 27, 'laboratorio', 'disponible', 3),
('S333', 25, 'laboratorio', 'mantenimiento', 3),
('S334', 28, 'salon', 'disponible', 3),
('S335', 167, 'auditorio', 'disponible', 3),
('S336', 31, 'salon', 'disponible', 3),
('S337', 39, 'salon', 'fuera de servicio', 3),
('S338', 48, 'salon', 'disponible', 3),
('S339', 42, 'salon', 'disponible', 3),
('S340', 45, 'salon', 'disponible', 3),
('S341', 21, 'laboratorio', 'disponible', 3),
('S342', 41, 'salon', 'mantenimiento', 3),
('S343', 18, 'laboratorio', 'disponible', 3),
('S344', 29, 'salon', 'disponible', 3),
('S345', 42, 'salon', 'disponible', 3),
('S346', 33, 'salon', 'disponible', 3),
('S347', 43, 'salon', 'mantenimiento', 3),
('S348', 24, 'laboratorio', 'disponible', 3),
('S349', 24, 'laboratorio', 'disponible', 3),
('S350', 38, 'salon', 'disponible', 3),
('S401', 34, 'salon', 'disponible', 4),
('S402', 35, 'salon', 'disponible', 4),
('S403', 288, 'auditorio', 'disponible', 4),
('S404', 36, 'salon', 'disponible', 4),
('S405', 17, 'laboratorio', 'disponible', 4),
('S406', 24, 'laboratorio', 'disponible', 4),
('S407', 20, 'salon', 'disponible', 4),
('S408', 256, 'auditorio', 'disponible', 4),
('S409', 33, 'salon', 'mantenimiento', 4),
('S410', 42, 'salon', 'disponible', 4),
('S411', 27, 'salon', 'disponible', 4),
('S412', 18, 'laboratorio', 'disponible', 4),
('S413', 45, 'salon', 'fuera de servicio', 4),
('S414', 21, 'salon', 'disponible', 4),
('S415', 131, 'auditorio', 'disponible', 4),
('S416', 25, 'laboratorio', 'fuera de servicio', 4),
('S417', 256, 'auditorio', 'disponible', 4),
('S418', 209, 'auditorio', 'disponible', 4),
('S419', 48, 'salon', 'disponible', 4),
('S420', 215, 'auditorio', 'disponible', 4),
('S421', 40, 'salon', 'disponible', 4),
('S422', 30, 'laboratorio', 'disponible', 4),
('S423', 22, 'salon', 'disponible', 4),
('S424', 30, 'salon', 'disponible', 4),
('S425', 24, 'salon', 'disponible', 4),
('S426', 24, 'salon', 'disponible', 4),
('S427', 33, 'salon', 'disponible', 4),
('S428', 21, 'salon', 'disponible', 4),
('S429', 48, 'salon', 'disponible', 4),
('S430', 105, 'auditorio', 'mantenimiento', 4),
('S431', 27, 'laboratorio', 'disponible', 4),
('S432', 176, 'auditorio', 'disponible', 4),
('S433', 207, 'auditorio', 'disponible', 4),
('S434', 22, 'laboratorio', 'disponible', 4),
('S435', 35, 'salon', 'disponible', 4),
('S436', 41, 'salon', 'disponible', 4),
('S437', 29, 'laboratorio', 'mantenimiento', 4),
('S438', 236, 'auditorio', 'disponible', 4),
('S439', 38, 'salon', 'disponible', 4),
('S440', 33, 'salon', 'disponible', 4),
('S441', 21, 'salon', 'disponible', 4),
('S442', 34, 'salon', 'disponible', 4),
('S443', 27, 'laboratorio', 'disponible', 4),
('S444', 207, 'auditorio', 'disponible', 4),
('S445', 20, 'salon', 'disponible', 4),
('S446', 50, 'salon', 'disponible', 4),
('S447', 16, 'laboratorio', 'disponible', 4),
('S448', 151, 'auditorio', 'disponible', 4),
('S449', 22, 'laboratorio', 'disponible', 4),
('S450', 21, 'laboratorio', 'disponible', 4),
('S501', 31, 'salon', 'disponible', 5),
('S502', 18, 'laboratorio', 'disponible', 5),
('S503', 29, 'salon', 'disponible', 5),
('S504', 29, 'salon', 'disponible', 5),
('S505', 196, 'auditorio', 'disponible', 5),
('S506', 17, 'laboratorio', 'disponible', 5),
('S507', 22, 'laboratorio', 'disponible', 5),
('S508', 18, 'laboratorio', 'disponible', 5),
('S509', 21, 'salon', 'disponible', 5),
('S510', 31, 'salon', 'disponible', 5),
('S511', 15, 'laboratorio', 'disponible', 5),
('S512', 18, 'laboratorio', 'disponible', 5),
('S513', 48, 'salon', 'disponible', 5),
('S514', 28, 'laboratorio', 'disponible', 5),
('S515', 40, 'salon', 'disponible', 5),
('S516', 30, 'laboratorio', 'disponible', 5),
('S517', 23, 'laboratorio', 'disponible', 5),
('S518', 49, 'salon', 'disponible', 5),
('S519', 162, 'auditorio', 'disponible', 5),
('S520', 41, 'salon', 'disponible', 5),
('S521', 47, 'salon', 'disponible', 5),
('S522', 31, 'salon', 'disponible', 5),
('S523', 48, 'salon', 'disponible', 5),
('S524', 242, 'auditorio', 'disponible', 5),
('S525', 121, 'auditorio', 'disponible', 5),
('S526', 37, 'salon', 'disponible', 5),
('S527', 30, 'laboratorio', 'disponible', 5),
('S528', 29, 'salon', 'disponible', 5),
('S529', 24, 'laboratorio', 'disponible', 5),
('S530', 37, 'salon', 'disponible', 5),
('S531', 43, 'salon', 'disponible', 5),
('S532', 34, 'salon', 'disponible', 5),
('S533', 23, 'salon', 'disponible', 5),
('S534', 43, 'salon', 'disponible', 5),
('S535', 20, 'laboratorio', 'disponible', 5),
('S536', 23, 'laboratorio', 'disponible', 5),
('S537', 234, 'auditorio', 'disponible', 5),
('S538', 149, 'auditorio', 'disponible', 5),
('S539', 29, 'salon', 'disponible', 5),
('S540', 28, 'salon', 'disponible', 5),
('S541', 29, 'salon', 'disponible', 5),
('S542', 47, 'salon', 'disponible', 5),
('S543', 20, 'salon', 'disponible', 5),
('S544', 34, 'salon', 'disponible', 5),
('S545', 164, 'auditorio', 'mantenimiento', 5),
('S546', 46, 'salon', 'disponible', 5),
('S547', 38, 'salon', 'disponible', 5),
('S548', 24, 'salon', 'disponible', 5),
('S549', 121, 'auditorio', 'fuera de servicio', 5),
('S550', 44, 'salon', 'disponible', 5);



INSERT INTO Cargo (nombre_cargo, descripcion, salario) VALUES
('Rector', 'Máxima autoridad académica y administrativa de la universidad', 15000.00),
('Vicerrector Académico', 'Responsable de la planificación y supervisión de actividades académicas', 12000.00),
('Vicerrector Administrativo', 'Encargado de la gestión administrativa y financiera', 12000.00),
('Decano', 'Encargado de dirigir una facultad y coordinar programas académicos', 9000.00),
('Director de Departamento', 'Gestiona un departamento académico específico', 7500.00),
('Jefe de Recursos Humanos', 'Responsable de la gestión del personal administrativo y docente', 7000.00),
('Jefe de Finanzas', 'Supervisa y administra los recursos financieros de la institución', 7000.00),
('Jefe de Biblioteca', 'Administra recursos bibliográficos y coordina servicios de préstamo', 6000.00),
('Jefe de Tecnología', 'Dirige y mantiene los sistemas informáticos y redes', 6500.00),
('Secretario Académico', 'Gestiona trámites académicos, actas y expedientes de estudiantes', 4500.00),
('Asistente Administrativo', 'Apoya en tareas de oficina, documentación y atención al público', 3500.00),
('Técnico de Laboratorio', 'Encargado del mantenimiento y preparación de equipos de laboratorio', 3200.00),
('Conserje', 'Mantiene la limpieza y el orden de las instalaciones', 1800.00),
('Portero', 'Controla el acceso a las instalaciones y proporciona información a visitantes', 2000.00),
('Chofer', 'Conduce vehículos oficiales y realiza traslados institucionales', 2200.00),
('Encargado de Mantenimiento', 'Realiza reparaciones y mantenimiento preventivo de las instalaciones', 2800.00),
('Coordinador de Eventos', 'Organiza y supervisa actividades y eventos institucionales', 4000.00),
('Diseñador Gráfico', 'Produce material visual para promoción y comunicación', 3500.00),
('Analista de Datos Académicos', 'Procesa y analiza datos para informes institucionales', 5000.00),
('Asesor Jurídico', 'Brinda asesoría legal a la universidad en temas administrativos y académicos', 8000.00);



-- Inserts para EmpleadoAdministrativo

INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000001', 'Emperatriz', 'Alonso', '50000001', 'pasaporte', 'emperatriz.alonso@gmail.com', 'emperatriz.alonso@universidadai.edu', '722558716', 'Pasadizo de Clímaco Blanes 76, Melilla, 92446', 'F', '1987-11-16', '2023-05-14', 'inactivo', 17, 3, 3);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000002', 'Daniela', 'Gordillo', '50000002', 'DNI', 'daniela.gordillo@gmail.com', 'daniela.gordillo@universidadai.edu', '675765257', 'Camino de Alexandra Barral 34 Apt. 47 , Murcia, 33378', 'M', '1984-09-06', '2021-11-26', 'licencia', 12, 15, 2);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000003', 'Fortunata', 'Torrecilla', '50000003', 'DNI', 'fortunata.torrecilla@gmail.com', 'fortunata.torrecilla@universidadai.edu', '127945698', 'Via Mercedes Sandoval 62, Zaragoza, 38597', 'M', '1991-09-11', '2020-11-13', 'activo', 9, 11, 4);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000004', 'Aristides', 'Gargallo', '50000004', 'DNI', 'aristides.gargallo@gmail.com', 'aristides.gargallo@universidadai.edu', '948985404', 'Cañada de Rodolfo Tolosa 8 Apt. 21 , Ávila, 45580', 'M', '1991-10-29', '2024-06-01', 'licencia', 17, 28, 5);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000005', 'Mateo', 'Mesa', '50000005', 'DNI', 'mateo.mesa@gmail.com', 'mateo.mesa@universidadai.edu', '011116522', 'Callejón Teresita Sanmartín 3 Piso 2 , Álava, 76470', 'F', '1968-08-29', '2022-01-16', 'activo', 3, 2, 2);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000006', 'Mireia', 'Pizarro', '50000006', 'DNI', 'mireia.pizarro@gmail.com', 'mireia.pizarro@universidadai.edu', '931814608', 'C. Pía Beltrán 75 Piso 1 , Almería, 31224', 'M', '1985-11-08', '2018-08-10', 'activo', 11, 33, 4);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000007', 'Tito', 'Tovar', '50000007', 'pasaporte', 'tito.tovar@gmail.com', 'tito.tovar@universidadai.edu', '735225180', 'Cuesta de Gala Sierra 33 Puerta 4 , Baleares, 38326', 'F', '1991-08-15', '2020-12-25', 'activo', 19, 49, 2);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000008', 'Ramona', 'Ros', '50000008', 'DNI', 'ramona.ros@gmail.com', 'ramona.ros@universidadai.edu', '129628488', 'Urbanización de Silvestre Blanes 70 Apt. 46 , Ávila, 09252', 'M', '1971-03-07', '2019-09-04', 'activo', 3, 13, 3);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000009', 'Cándida', 'Nieto', '50000009', 'pasaporte', 'cándida.nieto@gmail.com', 'cándida.nieto@universidadai.edu', '441591679', 'Paseo Gustavo Ariño 8, Sevilla, 90182', 'F', '1969-11-02', '2022-04-09', 'inactivo', 7, 16, 3);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000010', 'Teresita', 'Sanz', '50000010', 'DNI', 'teresita.sanz@gmail.com', 'teresita.sanz@universidadai.edu', '152306123', 'Paseo Norberto Oller 3 Apt. 52 , Lugo, 42795', 'F', '1974-03-02', '2025-02-07', 'inactivo', 2, 41, 4);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000011', 'Enrique', 'Rey', '50000011', 'pasaporte', 'enrique.rey@gmail.com', 'enrique.rey@universidadai.edu', '442686951', 'Camino de Roxana León 94 Puerta 3 , Pontevedra, 26784', 'M', '1965-06-08', '2015-11-29', 'activo', 16, 38, 2);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000012', 'Joaquina', 'Cabo', '50000012', 'pasaporte', 'joaquina.cabo@gmail.com', 'joaquina.cabo@universidadai.edu', '894801962', 'Acceso de Armando Cordero 45, Castellón, 26719', 'F', '1974-04-12', '2022-04-12', 'licencia', 4, 42, 1);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000013', 'Ibán', 'Mena', '50000013', 'pasaporte', 'ibán.mena@gmail.com', 'ibán.mena@universidadai.edu', '025493320', 'C. Mireia Fonseca 63 Puerta 3 , Ávila, 22732', 'M', '1975-04-06', '2020-04-04', 'inactivo', 7, 29, 2);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000014', 'Ámbar', 'Cámara', '50000014', 'DNI', 'ámbar.cámara@gmail.com', 'ámbar.cámara@universidadai.edu', '947672357', 'Acceso de Faustino Conde 84 Piso 7 , Melilla, 78192', 'M', '1991-02-05', '2023-02-06', 'licencia', 19, 2, 1);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000015', 'Genoveva', 'Ocaña', '50000015', 'DNI', 'genoveva.ocaña@gmail.com', 'genoveva.ocaña@universidadai.edu', '042478820', 'Paseo Jacobo Salinas 55, Vizcaya, 75300', 'M', '1984-09-23', '2018-12-22', 'inactivo', 18, 29, 1);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000016', 'José María', 'Arias', '50000016', 'pasaporte', 'josémaría.arias@gmail.com', 'josémaría.arias@universidadai.edu', '187077804', 'Cuesta Aníbal Morell 8 Puerta 1 , Málaga, 52848', 'F', '1992-04-28', '2021-12-14', 'activo', 4, 17, 4);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000017', 'Tere', 'Romero', '50000017', 'DNI', 'tere.romero@gmail.com', 'tere.romero@universidadai.edu', '484417876', 'C. Laura Rozas 34 Puerta 1 , Burgos, 31169', 'F', '1978-05-26', '2020-05-24', 'licencia', 13, 37, 5);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000018', 'Liliana', 'Coloma', '50000018', 'pasaporte', 'liliana.coloma@gmail.com', 'liliana.coloma@universidadai.edu', '166513024', 'Glorieta de Remedios Herrera 5 Apt. 20 , Vizcaya, 71962', 'M', '1999-12-25', '2019-11-29', 'inactivo', 18, 44, 5);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000019', 'Feliciano', 'Ugarte', '50000019', 'pasaporte', 'feliciano.ugarte@gmail.com', 'feliciano.ugarte@universidadai.edu', '189343110', 'Pasaje Fausto Martí 6 Apt. 95 , Ceuta, 54271', 'F', '1973-04-16', '2022-05-31', 'activo', 4, 25, 3);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000020', 'Dora', 'Cazorla', '50000020', 'pasaporte', 'dora.cazorla@gmail.com', 'dora.cazorla@universidadai.edu', '690828654', 'Callejón Cristóbal Gonzalez 39, Málaga, 01116', 'M', '1977-01-20', '2017-09-14', 'activo', 3, 46, 1);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000021', 'Lilia', 'Beltrán', '50000021', 'pasaporte', 'lilia.beltrán@gmail.com', 'lilia.beltrán@universidadai.edu', '799213754', 'Alameda de Victorino Pérez 479, Sevilla, 30468', 'M', '1984-02-13', '2023-01-11', 'inactivo', 6, 30, 2);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000022', 'Adoración', 'Barba', '50000022', 'DNI', 'adoración.barba@gmail.com', 'adoración.barba@universidadai.edu', '488791021', 'Acceso Ema Gámez 38, Teruel, 29156', 'M', '1977-04-12', '2023-04-30', 'licencia', 10, 32, 4);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000023', 'Luciano', 'Rivero', '50000023', 'DNI', 'luciano.rivero@gmail.com', 'luciano.rivero@universidadai.edu', '744811792', 'Ronda Esmeralda Puente 60 Piso 7 , Segovia, 66958', 'M', '1978-01-29', '2017-06-12', 'inactivo', 8, 11, 4);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000024', 'Ricarda', 'Suárez', '50000024', 'DNI', 'ricarda.suárez@gmail.com', 'ricarda.suárez@universidadai.edu', '770513887', 'Urbanización de Dionisio Dueñas 5 Piso 1 , Huelva, 98896', 'F', '1982-05-23', '2015-12-27', 'inactivo', 5, 11, 2);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000025', 'Aitor', 'Asenjo', '50000025', 'pasaporte', 'aitor.asenjo@gmail.com', 'aitor.asenjo@universidadai.edu', '164091175', 'Pasadizo Emilia Pozuelo 75 Apt. 08 , Cuenca, 97365', 'M', '1967-09-15', '2018-12-16', 'inactivo', 20, 42, 5);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000026', 'Rogelio', 'Niño', '50000026', 'pasaporte', 'rogelio.niño@gmail.com', 'rogelio.niño@universidadai.edu', '661998393', 'Calle Sancho Higueras 78 Piso 2 , Vizcaya, 31793', 'M', '1976-06-21', '2017-01-13', 'inactivo', 2, 28, 5);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000027', 'Néstor', 'Pintor', '50000027', 'DNI', 'néstor.pintor@gmail.com', 'néstor.pintor@universidadai.edu', '762320496', 'Acceso Amaya Milla 14, Alicante, 38802', 'M', '1977-05-17', '2015-10-16', 'licencia', 16, 42, 2);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000028', 'Natalio', 'Álvaro', '50000028', 'pasaporte', 'natalio.álvaro@gmail.com', 'natalio.álvaro@universidadai.edu', '126630201', 'Callejón de Seve Quintana 41, Santa Cruz de Tenerife, 25943', 'M', '1969-04-24', '2025-07-21', 'activo', 9, 34, 3);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000029', 'Blanca', 'Duran', '50000029', 'pasaporte', 'blanca.duran@gmail.com', 'blanca.duran@universidadai.edu', '982380121', 'Cañada Loida Cobo 72, Barcelona, 91899', 'M', '1965-06-12', '2024-12-14', 'activo', 20, 1, 3);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000030', 'Teresita', 'Yáñez', '50000030', 'DNI', 'teresita.yáñez@gmail.com', 'teresita.yáñez@universidadai.edu', '792380714', 'Cañada de Benigna Cabello 92, Soria, 72974', 'F', '1973-08-28', '2019-01-29', 'inactivo', 10, 23, 2);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000031', 'Heraclio', 'Ferrer', '50000031', 'pasaporte', 'heraclio.ferrer@gmail.com', 'heraclio.ferrer@universidadai.edu', '634122321', 'Vial de Irene Segovia 434, Barcelona, 11474', 'M', '1969-06-20', '2018-07-16', 'inactivo', 14, 11, 3);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000032', 'Ernesto', 'Valle', '50000032', 'pasaporte', 'ernesto.valle@gmail.com', 'ernesto.valle@universidadai.edu', '738777985', 'Via Malena Francisco 69 Puerta 9 , Cádiz, 86791', 'F', '1985-09-06', '2016-12-27', 'activo', 1, 48, 3);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000033', 'María Dolores', 'Serna', '50000033', 'pasaporte', 'maríadolores.serna@gmail.com', 'maríadolores.serna@universidadai.edu', '325690840', 'Paseo Ale Acedo 12, Badajoz, 72441', 'M', '1973-03-01', '2015-10-28', 'licencia', 7, 18, 4);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000034', 'Pío', 'Bolaños', '50000034', 'pasaporte', 'pío.bolaños@gmail.com', 'pío.bolaños@universidadai.edu', '190658138', 'Plaza de Merche Rojas 41 Apt. 06 , Albacete, 78306', 'M', '1979-10-24', '2024-09-03', 'inactivo', 20, 13, 1);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000035', 'Sergio', 'Español', '50000035', 'DNI', 'sergio.español@gmail.com', 'sergio.español@universidadai.edu', '543446453', 'Avenida de Paloma Mayoral 8, Vizcaya, 75936', 'M', '1975-07-10', '2018-08-15', 'inactivo', 5, 11, 1);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000036', 'Hugo', 'Torralba', '50000036', 'DNI', 'hugo.torralba@gmail.com', 'hugo.torralba@universidadai.edu', '195757079', 'Urbanización de Nando Carretero 96, Vizcaya, 50212', 'F', '1966-09-30', '2021-11-21', 'licencia', 6, 18, 2);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000037', 'Haroldo', 'Pons', '50000037', 'DNI', 'haroldo.pons@gmail.com', 'haroldo.pons@universidadai.edu', '027600786', 'Rambla Sabina Barberá 516 Puerta 6 , Albacete, 52457', 'F', '1975-11-11', '2015-10-12', 'licencia', 8, 36, 2);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000038', 'Jose Angel', 'Checa', '50000038', 'pasaporte', 'joseangel.checa@gmail.com', 'joseangel.checa@universidadai.edu', '324502940', 'Ronda Albert Cadenas 78, Teruel, 38228', 'F', '1988-06-09', '2020-05-02', 'inactivo', 7, 4, 1);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000039', 'Octavio', 'Luís', '50000039', 'DNI', 'octavio.luís@gmail.com', 'octavio.luís@universidadai.edu', '147029645', 'Camino Ángela Páez 70, Toledo, 20790', 'M', '1972-05-03', '2018-05-14', 'inactivo', 1, 39, 5);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000040', 'Ileana', 'Benavent', '50000040', 'DNI', 'ileana.benavent@gmail.com', 'ileana.benavent@universidadai.edu', '553155582', 'Pasaje de Tania Acero 25 Apt. 62 , Soria, 74652', 'M', '1980-09-27', '2019-11-04', 'inactivo', 2, 8, 5);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000041', 'Reyes', 'Valle', '50000041', 'pasaporte', 'reyes.valle@gmail.com', 'reyes.valle@universidadai.edu', '856857050', 'Pasaje Malena Ureña 1 Apt. 68 , Córdoba, 64003', 'M', '1979-12-19', '2017-07-01', 'activo', 9, 1, 3);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000042', 'Alma', 'Rosado', '50000042', 'pasaporte', 'alma.rosado@gmail.com', 'alma.rosado@universidadai.edu', '622562590', 'Avenida Faustino Sáenz 49 Apt. 80 , Castellón, 98364', 'M', '1984-11-07', '2020-01-13', 'inactivo', 4, 47, 4);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000043', 'Visitación', 'Sanchez', '50000043', 'pasaporte', 'visitación.sanchez@gmail.com', 'visitación.sanchez@universidadai.edu', '179920009', 'Glorieta Guadalupe Pedrosa 76, Guadalajara, 01472', 'F', '1994-10-16', '2019-02-12', 'licencia', 8, 25, 3);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000044', 'Miguel Ángel', 'Álvarez', '50000044', 'DNI', 'miguelángel.álvarez@gmail.com', 'miguelángel.álvarez@universidadai.edu', '804086694', 'Paseo María Manuela Caballero 8 Piso 1 , Lugo, 93676', 'F', '1979-12-20', '2017-12-07', 'licencia', 15, 7, 4);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000045', 'Santiago', 'Arévalo', '50000045', 'pasaporte', 'santiago.arévalo@gmail.com', 'santiago.arévalo@universidadai.edu', '645418036', 'Pasadizo Amparo Martínez 5, Ciudad, 68823', 'F', '1996-10-22', '2020-06-23', 'inactivo', 2, 30, 5);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000046', 'Lina', 'Sebastián', '50000046', 'DNI', 'lina.sebastián@gmail.com', 'lina.sebastián@universidadai.edu', '574681377', 'Acceso Dani Gámez 3, Ciudad, 28456', 'F', '1970-10-14', '2020-07-18', 'licencia', 4, 15, 2);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000047', 'Francisca', 'Hidalgo', '50000047', 'pasaporte', 'francisca.hidalgo@gmail.com', 'francisca.hidalgo@universidadai.edu', '199198513', 'Alameda de Pablo Badía 337, Sevilla, 36685', 'M', '1992-01-30', '2024-10-10', 'inactivo', 15, 25, 4);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000048', 'Violeta', 'Carpio', '50000048', 'DNI', 'violeta.carpio@gmail.com', 'violeta.carpio@universidadai.edu', '924433819', 'Callejón de Eusebio Almeida 397, Sevilla, 46089', 'M', '2000-03-15', '2021-05-31', 'inactivo', 14, 10, 5);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000049', 'Íñigo', 'Pagès', '50000049', 'DNI', 'íñigo.pagès@gmail.com', 'íñigo.pagès@universidadai.edu', '252642898', 'Paseo Ezequiel Ibarra 79, Asturias, 98031', 'M', '1997-11-24', '2025-03-03', 'inactivo', 5, 20, 5);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000050', 'Ambrosio', 'Viana', '50000050', 'pasaporte', 'ambrosio.viana@gmail.com', 'ambrosio.viana@universidadai.edu', '807057017', 'Ronda de Jose Antonio Salgado 59, Ciudad, 67856', 'F', '1979-12-09', '2024-07-22', 'licencia', 20, 12, 3);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000051', 'Aitor', 'Verdú', '50000051', 'pasaporte', 'aitor.verdú@gmail.com', 'aitor.verdú@universidadai.edu', '077323231', 'Pasaje Dani Ferrán 67, Badajoz, 54006', 'F', '1969-05-22', '2017-06-12', 'activo', 3, 26, 4);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000052', 'Ana Belén', 'Roig', '50000052', 'pasaporte', 'anabelén.roig@gmail.com', 'anabelén.roig@universidadai.edu', '119883827', 'Cuesta Felicidad Figueroa 27, León, 97543', 'F', '1996-02-14', '2024-03-31', 'inactivo', 14, 48, 4);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000053', 'Arturo', 'Llorente', '50000053', 'DNI', 'arturo.llorente@gmail.com', 'arturo.llorente@universidadai.edu', '998758119', 'Acceso Daniela Sáenz 82 Puerta 4 , Valladolid, 11637', 'F', '1986-07-08', '2023-05-30', 'activo', 10, 35, 1);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000054', 'Edelmiro', 'Huguet', '50000054', 'DNI', 'edelmiro.huguet@gmail.com', 'edelmiro.huguet@universidadai.edu', '659456527', 'Urbanización de Tere Alcolea 64 Apt. 04 , Pontevedra, 98851', 'M', '1988-03-13', '2021-01-25', 'licencia', 17, 14, 3);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000055', 'Delfina', 'Becerra', '50000055', 'pasaporte', 'delfina.becerra@gmail.com', 'delfina.becerra@universidadai.edu', '910217390', 'Paseo María Manuela Rey 66 Puerta 2 , Almería, 16912', 'M', '1994-11-08', '2022-12-05', 'activo', 13, 32, 5);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000056', 'Noé', 'Vicente', '50000056', 'pasaporte', 'noé.vicente@gmail.com', 'noé.vicente@universidadai.edu', '559632873', 'Ronda de Benito Mora 20, Castellón, 55981', 'M', '1980-11-17', '2015-09-11', 'activo', 8, 12, 1);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000057', 'Miriam', 'Aguiló', '50000057', 'pasaporte', 'miriam.aguiló@gmail.com', 'miriam.aguiló@universidadai.edu', '136378436', 'Glorieta de Alba Llano 31 Apt. 39 , Ciudad, 63899', 'M', '1973-05-30', '2020-09-02', 'licencia', 10, 42, 2);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000058', 'Zoraida', 'Gárate', '50000058', 'pasaporte', 'zoraida.gárate@gmail.com', 'zoraida.gárate@universidadai.edu', '686078768', 'Alameda José María Novoa 1 Apt. 96 , Sevilla, 06172', 'M', '1980-06-13', '2021-01-25', 'activo', 13, 2, 4);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000059', 'Brunilda', 'Doménech', '50000059', 'pasaporte', 'brunilda.doménech@gmail.com', 'brunilda.doménech@universidadai.edu', '198732619', 'Plaza de María Del Carmen Rivera 39 Puerta 0 , Asturias, 84699', 'M', '1995-10-26', '2018-07-14', 'activo', 17, 50, 1);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000060', 'Alberto', 'Rocamora', '50000060', 'pasaporte', 'alberto.rocamora@gmail.com', 'alberto.rocamora@universidadai.edu', '956382108', 'Callejón de Ángela Moliner 8, Girona, 99444', 'F', '1969-09-13', '2024-03-22', 'licencia', 10, 11, 2);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000061', 'Mayte', 'Gabaldón', '50000061', 'pasaporte', 'mayte.gabaldón@gmail.com', 'mayte.gabaldón@universidadai.edu', '326313607', 'Callejón Fabiana Montenegro 77 Puerta 7 , Valladolid, 94117', 'M', '2000-02-25', '2016-10-04', 'inactivo', 3, 26, 1);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000062', 'Imelda', 'Arias', '50000062', 'DNI', 'imelda.arias@gmail.com', 'imelda.arias@universidadai.edu', '513364561', 'Ronda Gracia Adán 2 Apt. 58 , La Coruña, 41365', 'M', '1982-05-12', '2015-11-09', 'inactivo', 14, 5, 5);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000063', 'Olivia', 'Marqués', '50000063', 'DNI', 'olivia.marqués@gmail.com', 'olivia.marqués@universidadai.edu', '854833474', 'Via de Amado Tejero 84, Huelva, 74002', 'F', '1997-02-01', '2021-06-21', 'activo', 18, 32, 2);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000064', 'Román', 'Clavero', '50000064', 'pasaporte', 'román.clavero@gmail.com', 'román.clavero@universidadai.edu', '437255307', 'Calle Aitana Martorell 5, Ciudad, 88211', 'M', '1971-06-27', '2023-01-14', 'inactivo', 17, 34, 5);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000065', 'Rosalinda', 'Barriga', '50000065', 'pasaporte', 'rosalinda.barriga@gmail.com', 'rosalinda.barriga@universidadai.edu', '763660777', 'Pasadizo Sarita Moliner 52 Apt. 48 , Lleida, 60914', 'M', '1977-12-06', '2025-01-31', 'activo', 11, 3, 5);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000066', 'Alejandro', 'Parejo', '50000066', 'DNI', 'alejandro.parejo@gmail.com', 'alejandro.parejo@universidadai.edu', '941962090', 'Plaza de Lidia Fuster 91 Puerta 1 , Soria, 09537', 'F', '1990-12-30', '2022-12-16', 'inactivo', 9, 32, 4);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000067', 'Rocío', 'Cobos', '50000067', 'DNI', 'rocío.cobos@gmail.com', 'rocío.cobos@universidadai.edu', '270446510', 'Avenida de Anna Bayo 58 Puerta 6 , La Coruña, 45425', 'M', '1966-08-01', '2023-09-22', 'inactivo', 2, 8, 2);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000068', 'Amancio', 'Cruz', '50000068', 'DNI', 'amancio.cruz@gmail.com', 'amancio.cruz@universidadai.edu', '410386682', 'Alameda de Rubén Lago 34 Piso 1 , Cádiz, 62167', 'M', '1997-11-23', '2020-12-23', 'activo', 17, 29, 3);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000069', 'Nacho', 'Catalá', '50000069', 'DNI', 'nacho.catalá@gmail.com', 'nacho.catalá@universidadai.edu', '528139922', 'Acceso Omar Bayona 76 Piso 4 , Sevilla, 43196', 'M', '1981-02-26', '2022-11-28', 'licencia', 20, 42, 2);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000070', 'Ramón', 'Canales', '50000070', 'pasaporte', 'ramón.canales@gmail.com', 'ramón.canales@universidadai.edu', '274332155', 'Callejón Leandro Ocaña 70 Puerta 4 , Segovia, 55374', 'F', '1991-06-11', '2016-01-05', 'inactivo', 7, 35, 4);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000071', 'Marcela', 'Alcolea', '50000071', 'pasaporte', 'marcela.alcolea@gmail.com', 'marcela.alcolea@universidadai.edu', '001816355', 'Rambla Anselmo Bautista 744, Toledo, 14348', 'M', '1966-01-22', '2025-05-20', 'inactivo', 7, 29, 2);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000072', 'Anastasio', 'Caparrós', '50000072', 'pasaporte', 'anastasio.caparrós@gmail.com', 'anastasio.caparrós@universidadai.edu', '232903553', 'Pasadizo de Nicolasa Agullo 45 Apt. 53 , Sevilla, 47865', 'M', '1999-03-26', '2020-12-18', 'licencia', 6, 41, 2);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000073', 'Agustina', 'Gabaldón', '50000073', 'pasaporte', 'agustina.gabaldón@gmail.com', 'agustina.gabaldón@universidadai.edu', '971806851', 'Rambla Sebastian Artigas 84, Huelva, 53543', 'M', '1967-11-29', '2020-10-30', 'licencia', 6, 7, 5);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000074', 'Brunilda', 'Gras', '50000074', 'pasaporte', 'brunilda.gras@gmail.com', 'brunilda.gras@universidadai.edu', '707615575', 'Pasadizo Juanita Duque 4 Puerta 6 , Alicante, 97776', 'M', '1987-01-28', '2024-02-03', 'licencia', 11, 10, 2);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000075', 'Lucía', 'Valenzuela', '50000075', 'DNI', 'lucía.valenzuela@gmail.com', 'lucía.valenzuela@universidadai.edu', '575102705', 'Acceso Sabas Herranz 17 Apt. 89 , Albacete, 38833', 'F', '1985-09-10', '2016-08-26', 'inactivo', 6, 10, 4);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000076', 'Quique', 'Pino', '50000076', 'pasaporte', 'quique.pino@gmail.com', 'quique.pino@universidadai.edu', '467722543', 'Plaza Sonia Ripoll 52, Ávila, 10500', 'M', '1973-12-31', '2019-06-10', 'activo', 14, 26, 5);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000077', 'Eustaquio', 'Espejo', '50000077', 'pasaporte', 'eustaquio.espejo@gmail.com', 'eustaquio.espejo@universidadai.edu', '022780832', 'Ronda Rosalina Álvaro 4, Ciudad, 36799', 'F', '1992-02-22', '2017-05-22', 'activo', 7, 13, 2);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000078', 'Teresa', 'Herrero', '50000078', 'pasaporte', 'teresa.herrero@gmail.com', 'teresa.herrero@universidadai.edu', '479734265', 'Alameda Tatiana Agudo 522 Piso 3 , Madrid, 77708', 'F', '1998-08-17', '2023-11-06', 'licencia', 18, 2, 1);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000079', 'Alma', 'Sevilla', '50000079', 'pasaporte', 'alma.sevilla@gmail.com', 'alma.sevilla@universidadai.edu', '458294131', 'Camino de Zoraida Diéguez 6, Badajoz, 68949', 'M', '1987-01-05', '2022-05-31', 'inactivo', 5, 21, 5);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000080', 'Pili', 'Solís', '50000080', 'pasaporte', 'pili.solís@gmail.com', 'pili.solís@universidadai.edu', '198496000', 'Ronda de Candela Galvez 15 Piso 7 , Ávila, 73324', 'M', '1972-11-07', '2022-06-14', 'inactivo', 6, 28, 1);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000081', 'Marcia', 'Carrera', '50000081', 'DNI', 'marcia.carrera@gmail.com', 'marcia.carrera@universidadai.edu', '261226659', 'Calle Cristóbal Montserrat 84 Piso 2 , Sevilla, 56746', 'F', '1998-12-15', '2020-03-04', 'inactivo', 3, 5, 1);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000082', 'Joel', 'Blazquez', '50000082', 'DNI', 'joel.blazquez@gmail.com', 'joel.blazquez@universidadai.edu', '116407458', 'Acceso Maximiliano Canals 9 Piso 9 , Madrid, 53237', 'F', '1970-11-25', '2016-09-05', 'inactivo', 11, 14, 2);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000083', 'Faustino', 'Plana', '50000083', 'DNI', 'faustino.plana@gmail.com', 'faustino.plana@universidadai.edu', '159759712', 'Ronda de Agapito Porta 92, Ceuta, 40414', 'F', '1977-08-27', '2023-05-13', 'inactivo', 11, 10, 2);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000084', 'Florina', 'Jiménez', '50000084', 'pasaporte', 'florina.jiménez@gmail.com', 'florina.jiménez@universidadai.edu', '559703765', 'Plaza Albert Lastra 82 Puerta 4 , Pontevedra, 75577', 'M', '1976-06-23', '2016-01-26', 'licencia', 1, 11, 4);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000085', 'Hernando', 'Barreda', '50000085', 'pasaporte', 'hernando.barreda@gmail.com', 'hernando.barreda@universidadai.edu', '644156739', 'Camino de Gema Corominas 479 Puerta 4 , Cantabria, 01777', 'M', '1981-10-09', '2024-11-15', 'licencia', 20, 49, 4);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000086', 'Poncio', 'Mendoza', '50000086', 'pasaporte', 'poncio.mendoza@gmail.com', 'poncio.mendoza@universidadai.edu', '229709515', 'Pasaje Aristides Llorens 92 Puerta 4 , Ceuta, 20290', 'F', '1996-04-18', '2023-11-08', 'licencia', 8, 5, 1);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000087', 'Corona', 'Alarcón', '50000087', 'pasaporte', 'corona.alarcón@gmail.com', 'corona.alarcón@universidadai.edu', '794696662', 'Plaza Demetrio Soto 9 Puerta 1 , Murcia, 88097', 'F', '1977-09-21', '2023-03-29', 'licencia', 5, 35, 1);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000088', 'Guillermo', 'Salvador', '50000088', 'DNI', 'guillermo.salvador@gmail.com', 'guillermo.salvador@universidadai.edu', '172437279', 'Avenida de Estela Araujo 5 Apt. 45 , Badajoz, 93677', 'M', '1978-05-20', '2024-01-22', 'activo', 1, 8, 5);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000089', 'Elodia', 'Blanco', '50000089', 'pasaporte', 'elodia.blanco@gmail.com', 'elodia.blanco@universidadai.edu', '495517110', 'Via de Jacobo Hierro 764 Apt. 15 , Cáceres, 56743', 'F', '1966-10-20', '2023-10-22', 'inactivo', 19, 45, 4);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000090', 'Pablo', 'Vergara', '50000090', 'DNI', 'pablo.vergara@gmail.com', 'pablo.vergara@universidadai.edu', '490381345', 'C. Eliseo Batlle 74, Córdoba, 85062', 'M', '1977-08-30', '2023-01-30', 'activo', 13, 19, 3);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000091', 'Francisco', 'Reina', '50000091', 'pasaporte', 'francisco.reina@gmail.com', 'francisco.reina@universidadai.edu', '405666694', 'Cuesta Gastón Pedraza 9 Puerta 8 , Albacete, 47815', 'M', '1969-11-24', '2025-07-13', 'inactivo', 9, 32, 4);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000092', 'Apolinar', 'Fernández', '50000092', 'DNI', 'apolinar.fernández@gmail.com', 'apolinar.fernández@universidadai.edu', '436731879', 'Paseo de Gabino Molina 85 Puerta 6 , Almería, 84892', 'F', '1967-03-23', '2024-04-14', 'activo', 19, 34, 1);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000093', 'Leandra', 'Pintor', '50000093', 'DNI', 'leandra.pintor@gmail.com', 'leandra.pintor@universidadai.edu', '395132076', 'Via Segismundo Acero 43 Apt. 46 , Cantabria, 00754', 'M', '1973-08-12', '2025-05-28', 'activo', 14, 16, 2);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000094', 'Natanael', 'Cordero', '50000094', 'DNI', 'natanael.cordero@gmail.com', 'natanael.cordero@universidadai.edu', '521015691', 'Callejón Ariadna Ponce 76 Piso 8 , Guadalajara, 47885', 'M', '1985-06-17', '2017-09-18', 'licencia', 3, 50, 1);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000095', 'Inmaculada', 'Carretero', '50000095', 'DNI', 'inmaculada.carretero@gmail.com', 'inmaculada.carretero@universidadai.edu', '930229987', 'Plaza de Gema Peláez 49, Las Palmas, 72830', 'F', '1976-03-30', '2024-10-26', 'inactivo', 16, 1, 5);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000096', 'Cristina', 'Gallardo', '50000096', 'pasaporte', 'cristina.gallardo@gmail.com', 'cristina.gallardo@universidadai.edu', '898564160', 'Via Baltasar Blanca 80 Puerta 6 , Álava, 58189', 'M', '1972-03-23', '2015-12-16', 'inactivo', 3, 50, 2);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000097', 'Cayetano', 'Villena', '50000097', 'DNI', 'cayetano.villena@gmail.com', 'cayetano.villena@universidadai.edu', '849059062', 'C. Narcisa Cámara 32, Madrid, 73875', 'F', '1981-04-23', '2023-03-17', 'activo', 19, 4, 5);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000098', 'Evaristo', 'Mayo', '50000098', 'DNI', 'evaristo.mayo@gmail.com', 'evaristo.mayo@universidadai.edu', '409938923', 'Callejón Macaria Murcia 66 Piso 9 , Santa Cruz de Tenerife, 85810', 'M', '1979-01-18', '2025-03-11', 'licencia', 4, 29, 5);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000099', 'Sancho', 'Peral', '50000099', 'DNI', 'sancho.peral@gmail.com', 'sancho.peral@universidadai.edu', '423499209', 'Pasadizo de Guiomar Guardiola 16, Baleares, 68985', 'F', '1999-06-02', '2022-03-31', 'licencia', 12, 16, 4);
INSERT INTO EmpleadoAdministrativo (codigo_empleado, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, fecha_vinculacion, estado, id_cargo, id_departamento, id_sede) VALUES ('EMP00000100', 'Albino', 'Barrio', '50000100', 'DNI', 'albino.barrio@gmail.com', 'albino.barrio@universidadai.edu', '142061316', 'Calle de Isidro Garrido 3, Albacete, 93653', 'F', '1977-05-28', '2024-10-26', 'licencia', 17, 43, 5);

INSERT INTO Docente (codigo_docente, nombres, apellidos, documento_identidad, tipo_documento, email_personal, email_institucional, telefono, direccion, sexo, fecha_nacimiento, titulo_academico, especializacion, tipo_contrato, fecha_vinculacion, estado, id_departamento, id_sede)
VALUES
('DOC000001', 'Jose', 'Alonso', '70000001', 'pasaporte', 'jose.alonso@gmail.com', 'jose.alonso@universidadai.edu', '532938788', 'Avenida Pánfilo Anglada 30 Piso 9 , Córdoba, 13545', 'M', '1964-10-09', 'Licenciado en Matemáticas', 'Química Orgánica', 'indefinido', '2022-11-13', 'activo', 39, 3),
('DOC000002', 'Marita', 'Leon', '70000002', 'pasaporte', 'marita.leon@gmail.com', 'marita.leon@universidadai.edu', '942613899', 'Callejón Bernardita Fonseca 11 Piso 6 , Zamora, 74213', 'F', '1990-10-10', 'Licenciado en Matemáticas', 'Química Orgánica', 'temporal', '2018-02-21', 'inactivo', 2, 1),
('DOC000003', 'Constanza', 'Torrents', '70000003', 'pasaporte', 'constanza.torrents@gmail.com', 'constanza.torrents@universidadai.edu', '112210493', 'Paseo de Candelas Perea 990, Barcelona, 56010', 'F', '1969-12-06', 'Doctor en Derecho', 'Química Orgánica', 'indefinido', '2019-12-24', 'activo', 45, 3),
('DOC000004', 'Felisa', 'Varela', '70000004', 'pasaporte', 'felisa.varela@gmail.com', 'felisa.varela@universidadai.edu', '970778234', 'Acceso de Benito Barbero 31 Piso 6 , Segovia, 84012', 'F', '1990-04-01', 'Licenciado en Matemáticas', 'Educación Infantil', 'indefinido', '2015-05-14', 'inactivo', 1, 4),
('DOC000005', 'Alondra', 'Espejo', '70000005', 'pasaporte', 'alondra.espejo@gmail.com', 'alondra.espejo@universidadai.edu', '646050863', 'Plaza de Leyre Agudo 51, Alicante, 38132', 'M', '1959-12-16', 'Ingeniero de Sistemas', 'Ingeniería Civil', 'indefinido', '2022-03-31', 'licencia', 33, 2),
('DOC000006', 'María', 'Mancebo', '70000006', 'pasaporte', 'maría.mancebo@gmail.com', 'maría.mancebo@universidadai.edu', '559899828', 'Rambla Marc Villa 22 Puerta 2 , Lugo, 91592', 'F', '1965-03-31', 'Magíster en Economía', 'Educación Infantil', 'indefinido', '2022-02-18', 'licencia', 32, 3),
('DOC000007', 'Margarita', 'Manrique', '70000007', 'DNI', 'margarita.manrique@gmail.com', 'margarita.manrique@universidadai.edu', '866383007', 'Calle Emilio Gras 20, Sevilla, 04504', 'F', '1985-06-08', 'Magíster en Economía', 'Macroeconomía', 'indefinido', '2018-01-21', 'activo', 43, 1),
('DOC000008', 'Natividad', 'Bosch', '70000008', 'DNI', 'natividad.bosch@gmail.com', 'natividad.bosch@universidadai.edu', '858704151', 'Callejón Kike Reig 75, Navarra, 50777', 'F', '1974-07-05', 'Licenciado en Matemáticas', 'Ingeniería Civil', 'indefinido', '2017-11-21', 'inactivo', 35, 5),
('DOC000009', 'Maximino', 'Peña', '70000009', 'pasaporte', 'maximino.peña@gmail.com', 'maximino.peña@universidadai.edu', '764611045', 'C. de Marcial Salmerón 455 Apt. 86 , Ourense, 97913', 'F', '1964-06-22', 'Magíster en Ingeniería', 'Ingeniería Civil', 'temporal', '2018-09-10', 'licencia', 28, 5),
('DOC000010', 'Eusebio', 'Benavides', '70000010', 'DNI', 'eusebio.benavides@gmail.com', 'eusebio.benavides@universidadai.edu', '811181970', 'C. de Iker Planas 78, Albacete, 77909', 'F', '1991-10-31', 'Químico', 'Ingeniería Civil', 'temporal', '2025-02-16', 'inactivo', 5, 5),
('DOC000011', 'Lupe', 'Laguna', '70000011', 'pasaporte', 'lupe.laguna@gmail.com', 'lupe.laguna@universidadai.edu', '750402885', 'Urbanización Noemí Pozo 47, Valencia, 09900', 'M', '1991-05-10', 'Biólogo', 'Educación Infantil', 'indefinido', '2019-08-11', 'licencia', 25, 4),
('DOC000012', 'Fabiana', 'Silva', '70000012', 'pasaporte', 'fabiana.silva@gmail.com', 'fabiana.silva@universidadai.edu', '884289370', 'Camino Anacleto Bonet 79 Piso 9 , Castellón, 36189', 'M', '1977-11-14', 'Doctor en Ciencias Sociales', 'Seguridad Informática', 'indefinido', '2018-08-14', 'licencia', 14, 4),
('DOC000013', 'Hector', 'Berenguer', '70000013', 'DNI', 'hector.berenguer@gmail.com', 'hector.berenguer@universidadai.edu', '523762562', 'Pasadizo de Manuela Sola 91 Puerta 6 , Teruel, 75282', 'M', '1973-02-27', 'Químico', 'Macroeconomía', 'temporal', '2019-08-07', 'licencia', 15, 3),
('DOC000014', 'Galo', 'Cañas', '70000014', 'DNI', 'galo.cañas@gmail.com', 'galo.cañas@universidadai.edu', '281927926', 'Rambla Jose Francisco Arellano 93 Piso 9 , Córdoba, 88546', 'F', '1961-03-30', 'Arquitecto', 'Macroeconomía', 'temporal', '2018-05-22', 'inactivo', 28, 2),
('DOC000015', 'Yésica', 'Roman', '70000015', 'DNI', 'yésica.roman@gmail.com', 'yésica.roman@universidadai.edu', '288220565', 'Avenida de Carlos Mancebo 6, Ourense, 41519', 'F', '1962-11-03', 'Doctor en Ciencias Sociales', 'Álgebra', 'temporal', '2015-03-08', 'activo', 22, 3),
('DOC000016', 'Abigaíl', 'Alcántara', '70000016', 'pasaporte', 'abigaíl.alcántara@gmail.com', 'abigaíl.alcántara@universidadai.edu', '224310639', 'Callejón Custodio Llano 7, Guadalajara, 41409', 'F', '1982-02-24', 'Licenciado en Matemáticas', 'Álgebra', 'temporal', '2021-07-18', 'activo', 40, 3),
('DOC000017', 'Inocencio', 'Sanz', '70000017', 'DNI', 'inocencio.sanz@gmail.com', 'inocencio.sanz@universidadai.edu', '381021849', 'Glorieta Juan Bautista Pineda 34, Guadalajara, 00123', 'M', '1989-04-09', 'Doctor en Ciencias Sociales', 'Ingeniería Civil', 'temporal', '2024-03-24', 'activo', 39, 1),
('DOC000018', 'Nydia', 'Campo', '70000018', 'DNI', 'nydia.campo@gmail.com', 'nydia.campo@universidadai.edu', '903722768', 'Acceso de Zoraida Roma 67, Murcia, 82747', 'F', '1964-05-23', 'Magíster en Ingeniería', 'Seguridad Informática', 'indefinido', '2023-04-08', 'inactivo', 41, 5),
('DOC000019', 'Nidia', 'Correa', '70000019', 'DNI', 'nidia.correa@gmail.com', 'nidia.correa@universidadai.edu', '289459535', 'Pasaje de Vito Vilanova 71, Guadalajara, 39043', 'F', '1968-06-27', 'Licenciado en Educación', 'Álgebra', 'indefinido', '2021-03-16', 'licencia', 13, 4),
('DOC000020', 'Jaime', 'Feliu', '70000020', 'pasaporte', 'jaime.feliu@gmail.com', 'jaime.feliu@universidadai.edu', '849686345', 'Paseo de Perlita Vega 59, Alicante, 89507', 'M', '1987-08-26', 'Licenciado en Educación', 'Microbiología', 'temporal', '2021-09-02', 'licencia', 31, 1),
('DOC000021', 'Zoraida', 'Marquez', '70000021', 'pasaporte', 'zoraida.marquez@gmail.com', 'zoraida.marquez@universidadai.edu', '368611004', 'Urbanización Cornelio Casas 224, Málaga, 64800', 'F', '1980-07-16', 'Arquitecto', 'Seguridad Informática', 'temporal', '2019-06-18', 'licencia', 18, 4),
('DOC000022', 'Matías', 'Ramírez', '70000022', 'pasaporte', 'matías.ramírez@gmail.com', 'matías.ramírez@universidadai.edu', '221122114', 'Glorieta de Pacífica Canales 78, Tarragona, 40744', 'F', '1965-07-13', 'Licenciado en Educación', 'Macroeconomía', 'indefinido', '2023-09-06', 'inactivo', 26, 4),
('DOC000023', 'Efraín', 'Agullo', '70000023', 'DNI', 'efraín.agullo@gmail.com', 'efraín.agullo@universidadai.edu', '502563430', 'Vial de Chuy Riera 88 Apt. 97 , Ceuta, 49218', 'F', '1990-01-24', 'Doctor en Ciencias Sociales', 'Diseño Urbano', 'temporal', '2016-10-04', 'activo', 21, 4),
('DOC000024', 'Silvia', 'Rodrigo', '70000024', 'DNI', 'silvia.rodrigo@gmail.com', 'silvia.rodrigo@universidadai.edu', '588642708', 'Callejón de Fidela Casado 144, Huesca, 59352', 'F', '1963-06-02', 'Arquitecto', 'Seguridad Informática', 'indefinido', '2025-03-16', 'inactivo', 5, 2),
('DOC000025', 'Clemente', 'Serra', '70000025', 'DNI', 'clemente.serra@gmail.com', 'clemente.serra@universidadai.edu', '276305744', 'Urbanización de Ernesto Ponce 9 Piso 8 , Badajoz, 28674', 'M', '1954-08-10', 'Licenciado en Educación', 'Seguridad Informática', 'temporal', '2016-02-12', 'inactivo', 8, 4),
('DOC000026', 'Marisa', 'Chico', '70000026', 'pasaporte', 'marisa.chico@gmail.com', 'marisa.chico@universidadai.edu', '940517051', 'Acceso Hugo Solana 976 Puerta 3 , La Rioja, 31662', 'M', '1980-06-03', 'Licenciado en Matemáticas', 'Derecho Constitucional', 'indefinido', '2020-01-15', 'activo', 42, 1),
('DOC000027', 'Sergio', 'Quintero', '70000027', 'pasaporte', 'sergio.quintero@gmail.com', 'sergio.quintero@universidadai.edu', '187141895', 'Acceso de Alejandra Cruz 97, Segovia, 17167', 'F', '1966-12-20', 'Magíster en Economía', 'Ingeniería Civil', 'indefinido', '2017-08-14', 'activo', 25, 2),
('DOC000028', 'Adoración', 'Acosta', '70000028', 'pasaporte', 'adoración.acosta@gmail.com', 'adoración.acosta@universidadai.edu', '275900803', 'Urbanización de Jacinta Arroyo 68 Puerta 9 , Zaragoza, 94495', 'M', '1985-06-18', 'Doctor en Ciencias Sociales', 'Derecho Constitucional', 'indefinido', '2017-05-13', 'inactivo', 49, 3),
('DOC000029', 'Patricia', 'Mayo', '70000029', 'pasaporte', 'patricia.mayo@gmail.com', 'patricia.mayo@universidadai.edu', '764775797', 'Callejón de Alejandra Amador 13, Teruel, 40424', 'M', '1965-07-24', 'Ingeniero de Sistemas', 'Álgebra', 'indefinido', '2018-10-17', 'inactivo', 40, 4),
('DOC000030', 'Francisco Javier', 'Aguilera', '70000030', 'DNI', 'francisco javier.aguilera@gmail.com', 'francisco javier.aguilera@universidadai.edu', '033770960', 'Avenida de Leire Busquets 41, Lleida, 48505', 'F', '1980-01-10', 'Magíster en Ingeniería', 'Ingeniería Civil', 'temporal', '2024-08-12', 'inactivo', 26, 5),
('DOC000031', 'Tatiana', 'Adán', '70000031', 'DNI', 'tatiana.adán@gmail.com', 'tatiana.adán@universidadai.edu', '743187155', 'Via Elodia Riba 65, Burgos, 89691', 'F', '1959-05-28', 'Químico', 'Antropología', 'temporal', '2018-09-23', 'activo', 7, 4),
('DOC000032', 'Nydia', 'Fuente', '70000032', 'pasaporte', 'nydia.fuente@gmail.com', 'nydia.fuente@universidadai.edu', '329670331', 'Plaza Fidel Lara 202 Apt. 82 , Asturias, 82181', 'F', '1984-12-08', 'Ingeniero de Sistemas', 'Educación Infantil', 'temporal', '2017-12-06', 'licencia', 27, 5),
('DOC000033', 'Jose Francisco', 'Tejera', '70000033', 'pasaporte', 'jose francisco.tejera@gmail.com', 'jose francisco.tejera@universidadai.edu', '763891539', 'Plaza Chita Ribes 1 Piso 3 , Sevilla, 75850', 'F', '1965-12-18', 'Biólogo', 'Macroeconomía', 'indefinido', '2020-10-04', 'activo', 25, 4),
('DOC000034', 'Rodrigo', 'Ortiz', '70000034', 'DNI', 'rodrigo.ortiz@gmail.com', 'rodrigo.ortiz@universidadai.edu', '891134576', 'Alameda Ciríaco Patiño 87, Ciudad, 62228', 'F', '1986-11-07', 'Licenciado en Matemáticas', 'Ingeniería Civil', 'indefinido', '2020-11-12', 'inactivo', 3, 3),
('DOC000035', 'Fabián', 'Cáceres', '70000035', 'pasaporte', 'fabián.cáceres@gmail.com', 'fabián.cáceres@universidadai.edu', '668573388', 'Callejón María Belén Font 38 Piso 4 , Ávila, 03408', 'M', '1974-02-27', 'Licenciado en Educación', 'Seguridad Informática', 'temporal', '2018-03-13', 'activo', 18, 4),
('DOC000036', 'Hortensia', 'Cid', '70000036', 'DNI', 'hortensia.cid@gmail.com', 'hortensia.cid@universidadai.edu', '992541624', 'Pasaje de Sabas Escribano 77, Navarra, 56370', 'M', '1986-03-11', 'Químico', 'Macroeconomía', 'temporal', '2020-04-10', 'activo', 33, 4),
('DOC000037', 'Juanito', 'Peiró', '70000037', 'pasaporte', 'juanito.peiró@gmail.com', 'juanito.peiró@universidadai.edu', '157135168', 'Camino de Vera Rivera 88 Apt. 26 , Ourense, 98972', 'F', '1977-03-16', 'Químico', 'Antropología', 'temporal', '2016-10-31', 'licencia', 10, 4),
('DOC000038', 'Iris', 'Caro', '70000038', 'pasaporte', 'iris.caro@gmail.com', 'iris.caro@universidadai.edu', '577925464', 'Calle de Rico Falcó 9 Apt. 23 , Ourense, 92697', 'F', '1965-07-13', 'Doctor en Ciencias Sociales', 'Ingeniería Civil', 'indefinido', '2015-06-12', 'inactivo', 35, 3),
('DOC000039', 'Clímaco', 'Calzada', '70000039', 'DNI', 'clímaco.calzada@gmail.com', 'clímaco.calzada@universidadai.edu', '336117315', 'Urbanización Olivia Capdevila 21 Puerta 6 , Tarragona, 79271', 'M', '1965-07-25', 'Biólogo', 'Seguridad Informática', 'indefinido', '2025-01-28', 'licencia', 32, 4),
('DOC000040', 'Ana Belén', 'Royo', '70000040', 'DNI', 'ana belén.royo@gmail.com', 'ana belén.royo@universidadai.edu', '503491717', 'Pasadizo Mario Ríos 222 Apt. 27 , Zaragoza, 06523', 'M', '1988-11-28', 'Biólogo', 'Antropología', 'indefinido', '2015-07-08', 'activo', 14, 3),
('DOC000041', 'Tecla', 'Almazán', '70000041', 'pasaporte', 'tecla.almazán@gmail.com', 'tecla.almazán@universidadai.edu', '809038666', 'Via de Elodia Vilaplana 58, Valladolid, 42502', 'F', '1977-04-16', 'Ingeniero de Sistemas', 'Álgebra', 'indefinido', '2024-11-25', 'inactivo', 22, 2),
('DOC000042', 'Isidro', 'Sans', '70000042', 'pasaporte', 'isidro.sans@gmail.com', 'isidro.sans@universidadai.edu', '001945504', 'Alameda de Ariel Atienza 271 Puerta 5 , León, 53363', 'F', '1970-02-18', 'Doctor en Ciencias Sociales', 'Álgebra', 'temporal', '2023-04-27', 'inactivo', 15, 2),
('DOC000043', 'Alejandro', 'Haro', '70000043', 'DNI', 'alejandro.haro@gmail.com', 'alejandro.haro@universidadai.edu', '268979804', 'Camino Georgina Espada 93, Almería, 43756', 'M', '1961-03-14', 'Licenciado en Matemáticas', 'Álgebra', 'temporal', '2022-11-19', 'licencia', 11, 3),
('DOC000044', 'Rosario', 'Miranda', '70000044', 'DNI', 'rosario.miranda@gmail.com', 'rosario.miranda@universidadai.edu', '498885503', 'Camino Dimas Benavente 13, Girona, 23877', 'F', '1981-10-25', 'Magíster en Ingeniería', 'Macroeconomía', 'indefinido', '2017-03-30', 'inactivo', 19, 4),
('DOC000045', 'Matilde', 'Manrique', '70000045', 'DNI', 'matilde.manrique@gmail.com', 'matilde.manrique@universidadai.edu', '963731771', 'Pasaje de Adelaida Redondo 83, Alicante, 83603', 'M', '1983-12-10', 'Biólogo', 'Seguridad Informática', 'indefinido', '2020-03-10', 'inactivo', 20, 4),
('DOC000046', 'Gerardo', 'Llopis', '70000046', 'DNI', 'gerardo.llopis@gmail.com', 'gerardo.llopis@universidadai.edu', '070752576', 'Glorieta de Hernando Aller 726 Piso 7 , Las Palmas, 36892', 'F', '1960-09-16', 'Magíster en Ingeniería', 'Diseño Urbano', 'indefinido', '2024-05-30', 'licencia', 13, 1),
('DOC000047', 'Amaya', 'Quero', '70000047', 'DNI', 'amaya.quero@gmail.com', 'amaya.quero@universidadai.edu', '734465459', 'Avenida Nicolasa Cervantes 35, Sevilla, 93186', 'F', '1955-07-24', 'Doctor en Derecho', 'Educación Infantil', 'temporal', '2017-07-30', 'activo', 33, 2),
('DOC000048', 'Vanesa', 'Macías', '70000048', 'pasaporte', 'vanesa.macías@gmail.com', 'vanesa.macías@universidadai.edu', '842590953', 'Via de Débora Ibarra 83 Piso 8 , Burgos, 81321', 'M', '1977-03-27', 'Biólogo', 'Derecho Constitucional', 'temporal', '2015-04-04', 'licencia', 50, 5),
('DOC000049', 'Osvaldo', 'Hurtado', '70000049', 'pasaporte', 'osvaldo.hurtado@gmail.com', 'osvaldo.hurtado@universidadai.edu', '979807291', 'Alameda Melania Diéguez 43 Puerta 6 , Huesca, 69552', 'M', '1954-09-21', 'Doctor en Derecho', 'Educación Infantil', 'temporal', '2019-01-04', 'licencia', 8, 2),
('DOC000050', 'Ramiro', 'Mas', '70000050', 'pasaporte', 'ramiro.mas@gmail.com', 'ramiro.mas@universidadai.edu', '381746583', 'Alameda Melisa Cañete 559, Lugo, 38044', 'M', '1974-10-19', 'Biólogo', 'Química Orgánica', 'temporal', '2018-06-16', 'inactivo', 2, 4),
('DOC000051', 'Candelario', 'Arroyo', '70000051', 'pasaporte', 'candelario.arroyo@gmail.com', 'candelario.arroyo@universidadai.edu', '852787924', 'C. de Concha Codina 2 Piso 9 , La Coruña, 47394', 'M', '1994-04-08', 'Arquitecto', 'Diseño Urbano', 'indefinido', '2020-08-05', 'licencia', 10, 1),
('DOC000052', 'Consuelo', 'Hurtado', '70000052', 'DNI', 'consuelo.hurtado@gmail.com', 'consuelo.hurtado@universidadai.edu', '415085133', 'Cuesta Carlito Valcárcel 6, Burgos, 63929', 'F', '1996-09-18', 'Arquitecto', 'Álgebra', 'indefinido', '2025-06-28', 'activo', 21, 1),
('DOC000053', 'Pepito', 'Ibarra', '70000053', 'DNI', 'pepito.ibarra@gmail.com', 'pepito.ibarra@universidadai.edu', '449008010', 'Camino Moisés Heredia 2 Apt. 21 , La Coruña, 32213', 'F', '1969-07-28', 'Químico', 'Álgebra', 'indefinido', '2021-07-04', 'activo', 21, 1),
('DOC000054', 'Lisandro', 'Tamayo', '70000054', 'DNI', 'lisandro.tamayo@gmail.com', 'lisandro.tamayo@universidadai.edu', '603478591', 'Camino de Edgardo Cerro 93, Zamora, 73030', 'F', '1969-08-30', 'Ingeniero de Sistemas', 'Antropología', 'temporal', '2024-11-20', 'activo', 15, 3),
('DOC000055', 'Íngrid', 'Rodrigo', '70000055', 'pasaporte', 'íngrid.rodrigo@gmail.com', 'íngrid.rodrigo@universidadai.edu', '785414176', 'Avenida de Rufino Gil 3 Piso 6 , Álava, 73501', 'F', '1983-10-26', 'Magíster en Ingeniería', 'Educación Infantil', 'indefinido', '2018-01-18', 'inactivo', 25, 4),
('DOC000056', 'Jovita', 'Lasa', '70000056', 'DNI', 'jovita.lasa@gmail.com', 'jovita.lasa@universidadai.edu', '501826550', 'Cuesta de Graciela Ros 34, Lleida, 25899', 'F', '1965-01-08', 'Arquitecto', 'Microbiología', 'temporal', '2020-06-06', 'activo', 31, 4),
('DOC000057', 'Emilio', 'Cerezo', '70000057', 'DNI', 'emilio.cerezo@gmail.com', 'emilio.cerezo@universidadai.edu', '374009088', 'Via de Juan Carlos Vallejo 27 Apt. 36 , Teruel, 09685', 'F', '1974-09-20', 'Ingeniero de Sistemas', 'Microbiología', 'indefinido', '2020-06-17', 'inactivo', 27, 1),
('DOC000058', 'Nacio', 'Casanova', '70000058', 'DNI', 'nacio.casanova@gmail.com', 'nacio.casanova@universidadai.edu', '154129203', 'Rambla de José Ángel Patiño 6, Cantabria, 07495', 'F', '1957-09-16', 'Doctor en Derecho', 'Microbiología', 'indefinido', '2016-02-09', 'licencia', 46, 2),
('DOC000059', 'Blanca', 'Palomo', '70000059', 'DNI', 'blanca.palomo@gmail.com', 'blanca.palomo@universidadai.edu', '610250923', 'Pasaje de Victoriano Carvajal 67 Apt. 60 , Huesca, 39093', 'F', '1964-10-28', 'Magíster en Ingeniería', 'Diseño Urbano', 'temporal', '2025-03-21', 'licencia', 38, 3),
('DOC000060', 'Mauricio', 'Sabater', '70000060', 'DNI', 'mauricio.sabater@gmail.com', 'mauricio.sabater@universidadai.edu', '162057952', 'Pasaje de Carmen Jáuregui 751, Cádiz, 93886', 'F', '1969-06-28', 'Magíster en Economía', 'Antropología', 'indefinido', '2019-10-15', 'activo', 3, 3),
('DOC000061', 'Nazario', 'Aragonés', '70000061', 'pasaporte', 'nazario.aragonés@gmail.com', 'nazario.aragonés@universidadai.edu', '621475553', 'C. Reyes Jurado 21 Apt. 98 , Tarragona, 52150', 'F', '1962-03-08', 'Doctor en Derecho', 'Educación Infantil', 'temporal', '2020-08-14', 'inactivo', 28, 1),
('DOC000062', 'Hernán', 'Castañeda', '70000062', 'pasaporte', 'hernán.castañeda@gmail.com', 'hernán.castañeda@universidadai.edu', '688508590', 'Glorieta de Ema Tena 12, Salamanca, 30805', 'F', '1969-11-17', 'Biólogo', 'Álgebra', 'indefinido', '2024-09-01', 'inactivo', 48, 2),
('DOC000063', 'Aura', 'Pelayo', '70000063', 'DNI', 'aura.pelayo@gmail.com', 'aura.pelayo@universidadai.edu', '676179025', 'Glorieta de Luis Rueda 57, Murcia, 41384', 'M', '1974-09-01', 'Doctor en Derecho', 'Microbiología', 'indefinido', '2015-09-27', 'inactivo', 24, 1),
('DOC000064', 'Gonzalo', 'Arévalo', '70000064', 'pasaporte', 'gonzalo.arévalo@gmail.com', 'gonzalo.arévalo@universidadai.edu', '353726675', 'Rambla de Édgar Español 64, Valencia, 42636', 'F', '1977-02-17', 'Licenciado en Matemáticas', 'Seguridad Informática', 'temporal', '2020-08-27', 'activo', 36, 5),
('DOC000065', 'Rosario', 'Manuel', '70000065', 'pasaporte', 'rosario.manuel@gmail.com', 'rosario.manuel@universidadai.edu', '584521034', 'Urbanización Emigdio Gaya 82 Puerta 2 , Cuenca, 45068', 'F', '1984-03-11', 'Magíster en Economía', 'Microbiología', 'temporal', '2015-11-13', 'activo', 11, 1),
('DOC000066', 'Visitación', 'Alberola', '70000066', 'pasaporte', 'visitación.alberola@gmail.com', 'visitación.alberola@universidadai.edu', '069225146', 'Cuesta Úrsula Pi 86 Puerta 4 , Barcelona, 79047', 'F', '1958-04-01', 'Ingeniero de Sistemas', 'Antropología', 'temporal', '2017-02-06', 'licencia', 15, 5),
('DOC000067', 'Enrique', 'Salcedo', '70000067', 'pasaporte', 'enrique.salcedo@gmail.com', 'enrique.salcedo@universidadai.edu', '038468727', 'Rambla de Flor Maza 64, Córdoba, 66322', 'F', '1976-01-26', 'Biólogo', 'Microbiología', 'indefinido', '2015-01-12', 'activo', 11, 2),
('DOC000068', 'Nazario', 'Albero', '70000068', 'pasaporte', 'nazario.albero@gmail.com', 'nazario.albero@universidadai.edu', '468971518', 'Alameda María Ángeles Valenzuela 348, Cantabria, 63210', 'F', '1992-01-07', 'Arquitecto', 'Derecho Constitucional', 'temporal', '2024-11-02', 'activo', 47, 2),
('DOC000069', 'Albert', 'Isern', '70000069', 'pasaporte', 'albert.isern@gmail.com', 'albert.isern@universidadai.edu', '163016684', 'Plaza de Maximiano Águila 475 Puerta 7 , Santa Cruz de Tenerife, 26869', 'M', '1966-01-01', 'Doctor en Derecho', 'Derecho Constitucional', 'indefinido', '2022-12-17', 'licencia', 47, 4),
('DOC000070', 'Lorenza', 'Hervás', '70000070', 'pasaporte', 'lorenza.hervás@gmail.com', 'lorenza.hervás@universidadai.edu', '611511332', 'Paseo Rufino Monreal 9, Palencia, 10680', 'M', '1963-06-20', 'Licenciado en Educación', 'Microbiología', 'temporal', '2018-11-29', 'activo', 9, 2),
('DOC000071', 'Rómulo', 'Castell', '70000071', 'pasaporte', 'rómulo.castell@gmail.com', 'rómulo.castell@universidadai.edu', '525735229', 'Via Ildefonso Cuervo 726, Málaga, 00332', 'M', '1960-07-10', 'Arquitecto', 'Diseño Urbano', 'indefinido', '2019-08-16', 'activo', 6, 4),
('DOC000072', 'Jose Miguel', 'Terrón', '70000072', 'pasaporte', 'jose miguel.terrón@gmail.com', 'jose miguel.terrón@universidadai.edu', '763768497', 'Avenida Fulgencio Navas 2, Alicante, 12736', 'F', '1988-03-23', 'Arquitecto', 'Diseño Urbano', 'temporal', '2017-05-21', 'activo', 19, 1),
('DOC000073', 'Macarena', 'Avilés', '70000073', 'DNI', 'macarena.avilés@gmail.com', 'macarena.avilés@universidadai.edu', '881674839', 'Paseo Mario Jiménez 58, Murcia, 63951', 'F', '1984-07-02', 'Doctor en Derecho', 'Diseño Urbano', 'indefinido', '2017-11-19', 'activo', 13, 1),
('DOC000074', 'Angelita', 'Mancebo', '70000074', 'DNI', 'angelita.mancebo@gmail.com', 'angelita.mancebo@universidadai.edu', '239587397', 'Rambla de Cloe Ferrero 1, Pontevedra, 39575', 'F', '1964-01-31', 'Ingeniero de Sistemas', 'Educación Infantil', 'temporal', '2017-12-06', 'inactivo', 49, 5),
('DOC000075', 'Marisol', 'Cerezo', '70000075', 'DNI', 'marisol.cerezo@gmail.com', 'marisol.cerezo@universidadai.edu', '820842162', 'Pasaje Leocadio Arellano 37 Apt. 47 , Barcelona, 05098', 'F', '1972-07-23', 'Biólogo', 'Microbiología', 'temporal', '2016-04-30', 'licencia', 39, 2),
('DOC000076', 'Gilberto', 'Rosell', '70000076', 'pasaporte', 'gilberto.rosell@gmail.com', 'gilberto.rosell@universidadai.edu', '654821810', 'Urbanización de Modesta Lara 797, Ciudad, 68200', 'M', '1965-05-20', 'Ingeniero de Sistemas', 'Macroeconomía', 'temporal', '2017-07-06', 'licencia', 31, 3),
('DOC000077', 'Patricio', 'Machado', '70000077', 'pasaporte', 'patricio.machado@gmail.com', 'patricio.machado@universidadai.edu', '630310679', 'Paseo de Lara Barco 30, Ciudad, 15954', 'F', '1979-01-30', 'Químico', 'Seguridad Informática', 'indefinido', '2024-08-04', 'activo', 32, 4),
('DOC000078', 'Calisto', 'Cornejo', '70000078', 'pasaporte', 'calisto.cornejo@gmail.com', 'calisto.cornejo@universidadai.edu', '287465103', 'Glorieta de Aura Almansa 87, La Coruña, 14826', 'M', '1990-11-25', 'Arquitecto', 'Álgebra', 'temporal', '2018-02-22', 'inactivo', 4, 4),
('DOC000079', 'Amarilis', 'Duque', '70000079', 'pasaporte', 'amarilis.duque@gmail.com', 'amarilis.duque@universidadai.edu', '148109568', 'Cuesta Remedios Pereira 111 Puerta 6 , Toledo, 57273', 'M', '1993-02-26', 'Doctor en Derecho', 'Diseño Urbano', 'temporal', '2019-03-07', 'licencia', 22, 5),
('DOC000080', 'Mayte', 'Zamorano', '70000080', 'DNI', 'mayte.zamorano@gmail.com', 'mayte.zamorano@universidadai.edu', '642748742', 'C. de Juan Luis Pintor 77 Apt. 42 , Granada, 49629', 'M', '1973-01-10', 'Licenciado en Matemáticas', 'Educación Infantil', 'indefinido', '2019-08-30', 'licencia', 20, 1),
('DOC000081', 'Demetrio', 'Cervera', '70000081', 'DNI', 'demetrio.cervera@gmail.com', 'demetrio.cervera@universidadai.edu', '015804423', 'Paseo Yéssica Larrea 59, Córdoba, 74625', 'F', '1961-12-15', 'Magíster en Economía', 'Antropología', 'temporal', '2017-03-23', 'inactivo', 43, 1),
('DOC000082', 'Fabiana', 'Terrón', '70000082', 'pasaporte', 'fabiana.terrón@gmail.com', 'fabiana.terrón@universidadai.edu', '373602005', 'Urbanización María Cristina Roman 40 Piso 8 , Cuenca, 05692', 'F', '1969-09-02', 'Biólogo', 'Microbiología', 'temporal', '2015-05-05', 'licencia', 31, 1),
('DOC000083', 'Nacio', 'Peláez', '70000083', 'pasaporte', 'nacio.peláez@gmail.com', 'nacio.peláez@universidadai.edu', '261668374', 'Avenida de Toribio Barrena 66 Apt. 73 , Ceuta, 56318', 'M', '1980-10-03', 'Doctor en Derecho', 'Ingeniería Civil', 'temporal', '2023-08-04', 'inactivo', 31, 1),
('DOC000084', 'Benigna', 'Lastra', '70000084', 'DNI', 'benigna.lastra@gmail.com', 'benigna.lastra@universidadai.edu', '267551426', 'Pasadizo Emigdio Casanovas 78 Piso 9 , Burgos, 48578', 'M', '1969-02-03', 'Magíster en Economía', 'Macroeconomía', 'indefinido', '2020-03-01', 'licencia', 25, 2),
('DOC000085', 'Alicia', 'Linares', '70000085', 'pasaporte', 'alicia.linares@gmail.com', 'alicia.linares@universidadai.edu', '599977896', 'Vial Piedad Palacios 8 Piso 2 , Santa Cruz de Tenerife, 82344', 'M', '1964-09-30', 'Licenciado en Matemáticas', 'Derecho Constitucional', 'temporal', '2025-03-23', 'inactivo', 44, 3),
('DOC000086', 'Salomé', 'Mendoza', '70000086', 'DNI', 'salomé.mendoza@gmail.com', 'salomé.mendoza@universidadai.edu', '355286448', 'Rambla de Ciríaco Alvarado 76 Piso 5 , Almería, 94389', 'F', '1964-01-16', 'Biólogo', 'Derecho Constitucional', 'indefinido', '2017-10-13', 'activo', 44, 5),
('DOC000087', 'Abraham', 'Aller', '70000087', 'DNI', 'abraham.aller@gmail.com', 'abraham.aller@universidadai.edu', '568979062', 'Urbanización de Gerónimo Castro 1 Piso 8 , Ceuta, 09134', 'M', '1956-08-24', 'Magíster en Ingeniería', 'Diseño Urbano', 'temporal', '2018-11-11', 'activo', 8, 2),
('DOC000088', 'Candela', 'Noriega', '70000088', 'pasaporte', 'candela.noriega@gmail.com', 'candela.noriega@universidadai.edu', '667983713', 'Acceso Fausto Sans 267 Apt. 84 , Almería, 39607', 'M', '1985-12-24', 'Licenciado en Matemáticas', 'Química Orgánica', 'temporal', '2022-01-07', 'activo', 42, 1),
('DOC000089', 'Omar', 'Cobo', '70000089', 'pasaporte', 'omar.cobo@gmail.com', 'omar.cobo@universidadai.edu', '207509610', 'Alameda Manuel Cañellas 83, Tarragona, 74333', 'F', '1982-12-13', 'Arquitecto', 'Ingeniería Civil', 'indefinido', '2023-09-24', 'activo', 36, 5),
('DOC000090', 'Ramona', 'Bayo', '70000090', 'pasaporte', 'ramona.bayo@gmail.com', 'ramona.bayo@universidadai.edu', '477563595', 'Via Román Blanes 31, Cantabria, 82945', 'F', '1967-01-27', 'Biólogo', 'Microbiología', 'indefinido', '2019-10-05', 'activo', 26, 2),
('DOC000091', 'Reina', 'Miralles', '70000091', 'DNI', 'reina.miralles@gmail.com', 'reina.miralles@universidadai.edu', '308386788', 'Ronda de Samuel Franco 39 Puerta 9 , Guipúzcoa, 05745', 'M', '1965-06-13', 'Químico', 'Ingeniería Civil', 'temporal', '2017-01-25', 'activo', 29, 2),
('DOC000092', 'Piedad', 'Casares', '70000092', 'pasaporte', 'piedad.casares@gmail.com', 'piedad.casares@universidadai.edu', '528248249', 'Cuesta Rosalina Codina 138 Piso 9 , Guipúzcoa, 61444', 'M', '1997-09-04', 'Químico', 'Álgebra', 'temporal', '2022-11-17', 'inactivo', 33, 4),
('DOC000093', 'Ángeles', 'Guillén', '70000093', 'pasaporte', 'ángeles.guillén@gmail.com', 'ángeles.guillén@universidadai.edu', '851230966', 'Callejón Eusebio Fernandez 861 Apt. 36 , Palencia, 25926', 'M', '1966-07-31', 'Magíster en Ingeniería', 'Seguridad Informática', 'indefinido', '2021-06-06', 'inactivo', 6, 1),
('DOC000094', 'Martina', 'Llopis', '70000094', 'DNI', 'martina.llopis@gmail.com', 'martina.llopis@universidadai.edu', '760817100', 'Camino de Manuelita España 998 Apt. 12 , Cáceres, 66364', 'M', '1983-02-25', 'Doctor en Derecho', 'Química Orgánica', 'temporal', '2023-05-23', 'licencia', 10, 5),
('DOC000095', 'Dalila', 'Solé', '70000095', 'pasaporte', 'dalila.solé@gmail.com', 'dalila.solé@universidadai.edu', '697549109', 'Cañada de Edelmira Vizcaíno 32 Piso 7 , La Coruña, 03031', 'M', '1980-10-09', 'Ingeniero de Sistemas', 'Derecho Constitucional', 'temporal', '2022-07-06', 'activo', 25, 4),
('DOC000096', 'Balduino', 'Benitez', '70000096', 'DNI', 'balduino.benitez@gmail.com', 'balduino.benitez@universidadai.edu', '477528448', 'Avenida de Nacio Roura 887, Ourense, 63968', 'F', '1988-05-29', 'Licenciado en Matemáticas', 'Derecho Constitucional', 'temporal', '2022-05-25', 'licencia', 29, 3),
('DOC000097', 'Elías', 'Juan', '70000097', 'pasaporte', 'elías.juan@gmail.com', 'elías.juan@universidadai.edu', '542490195', 'Paseo Encarnacion Torrens 35, Sevilla, 71857', 'M', '1980-12-15', 'Químico', 'Diseño Urbano', 'temporal', '2015-11-18', 'licencia', 35, 2),
('DOC000098', 'Otilia', 'Pereira', '70000098', 'DNI', 'otilia.pereira@gmail.com', 'otilia.pereira@universidadai.edu', '517804228', 'C. de Abigaíl Torrecilla 22 Puerta 2 , La Rioja, 58911', 'F', '1987-01-16', 'Ingeniero de Sistemas', 'Ingeniería Civil', 'indefinido', '2017-09-20', 'licencia', 5, 4),
('DOC000099', 'Máximo', 'Tomás', '70000099', 'DNI', 'máximo.tomás@gmail.com', 'máximo.tomás@universidadai.edu', '399645909', 'Alameda Paola Vélez 789 Piso 7 , Santa Cruz de Tenerife, 09393', 'M', '1969-11-19', 'Ingeniero de Sistemas', 'Educación Infantil', 'indefinido', '2022-08-19', 'inactivo', 15, 3),
('DOC000100', 'Miguel', 'Jurado', '70000100', 'pasaporte', 'miguel.jurado@gmail.com', 'miguel.jurado@universidadai.edu', '842058299', 'Vial de Débora Castellanos 34, Ávila, 90742', 'M', '1986-07-22', 'Licenciado en Educación', 'Química Orgánica', 'indefinido', '2016-01-21', 'licencia', 1, 4);

INSERT INTO Decano (fecha_nombramiento, fecha_fin_periodo, estado, id_docente, id_facultad)
VALUES
('2018-03-15', '2022-03-14', 'inactivo', 1, 1),
('2022-04-01', NULL, 'activo', 2, 2),
('2019-05-10', '2023-05-09', 'inactivo', 3, 3),
('2023-06-01', NULL, 'activo', 4, 4),
('2020-07-20', '2024-07-19', 'inactivo', 5, 5),
('2024-01-10', NULL, 'activo', 6, 6),
('2018-09-05', '2022-09-04', 'inactivo', 7, 7),
('2022-10-01', NULL, 'activo', 8, 8),
('2019-11-15', '2023-11-14', 'inactivo', 9, 9),
('2023-12-01', NULL, 'activo', 10, 10),

('2018-03-15', '2022-03-14', 'inactivo', 11, 11),
('2022-04-01', NULL, 'activo', 12, 12),
('2019-05-10', '2023-05-09', 'inactivo', 13, 13),
('2023-06-01', NULL, 'activo', 14, 14),
('2020-07-20', '2024-07-19', 'inactivo', 15, 15),
('2024-01-10', NULL, 'activo', 16, 16),
('2018-09-05', '2022-09-04', 'inactivo', 17, 17),
('2022-10-01', NULL, 'activo', 18, 18),
('2019-11-15', '2023-11-14', 'inactivo', 19, 19),
('2023-12-01', NULL, 'activo', 20, 20),

('2018-03-15', '2022-03-14', 'inactivo', 21, 21),
('2022-04-01', NULL, 'activo', 22, 22),
('2019-05-10', '2023-05-09', 'inactivo', 23, 23),
('2023-06-01', NULL, 'activo', 24, 24),
('2020-07-20', '2024-07-19', 'inactivo', 25, 25),
('2024-01-10', NULL, 'activo', 26, 26),
('2018-09-05', '2022-09-04', 'inactivo', 27, 27),
('2022-10-01', NULL, 'activo', 28, 28),
('2019-11-15', '2023-11-14', 'inactivo', 29, 29),
('2023-12-01', NULL, 'activo', 30, 30),

('2018-03-15', '2022-03-14', 'inactivo', 31, 31),
('2022-04-01', NULL, 'activo', 32, 32),
('2019-05-10', '2023-05-09', 'inactivo', 33, 33),
('2023-06-01', NULL, 'activo', 34, 34),
('2020-07-20', '2024-07-19', 'inactivo', 35, 35),
('2024-01-10', NULL, 'activo', 36, 36),
('2018-09-05', '2022-09-04', 'inactivo', 37, 37),
('2022-10-01', NULL, 'activo', 38, 38),
('2019-11-15', '2023-11-14', 'inactivo', 39, 39),
('2023-12-01', NULL, 'activo', 40, 40),

('2018-03-15', '2022-03-14', 'inactivo', 41, 41),
('2022-04-01', NULL, 'activo', 42, 42),
('2019-05-10', '2023-05-09', 'inactivo', 43, 43),
('2023-06-01', NULL, 'activo', 44, 44),
('2020-07-20', '2024-07-19', 'inactivo', 45, 45),
('2024-01-10', NULL, 'activo', 46, 46),
('2018-09-05', '2022-09-04', 'inactivo', 47, 47),
('2022-10-01', NULL, 'activo', 48, 48),
('2019-11-15', '2023-11-14', 'inactivo', 49, 49),
('2023-12-01', NULL, 'activo', 50, 50);

INSERT INTO Estudiante (codigo_estudiante, nombres, apellidos, documento_identidad, tipo_documento, fecha_nacimiento, sexo, email_personal, email_institucional, telefono, direccion, estado, fecha_ingreso, tipo_estudiante, id_carrera, id_sede)
VALUES
('e202319582', 'Juan', 'Sanchez Ramirez', '95822412', 'DNI', '2002-08-11', 'M', 'juan.sanchez412@mail.com', 'e202319582@autonoma.edu.pe', '933387262', 'Psje. Las Rosas 474', 'activo', '2023-12-24', 'posgrado', 36, 1),
('e201612494', 'Juan', 'Castro Cruz', '24942603', 'DNI', '1995-05-01', 'M', 'juan.castro603@mail.com', 'e201612494@autonoma.edu.pe', '926773602', 'Jr. Pinos 3', 'inactivo', '2016-01-18', 'pregrado', 36, 1),
('e202221335', 'Patricia', 'Ramirez Ramirez', '13356886', 'DNI', '2007-06-19', 'F', 'patricia.ramirez886@mail.com', 'e202221335@autonoma.edu.pe', '923430980', 'Av. Mar 59', 'activo', '2022-06-04', 'pregrado', 41, 1),
('e201514691', 'Juan', 'Cruz Quispe', '46913810', 'DNI', '1999-03-03', 'M', 'juan.cruz810@mail.com', 'e201514691@autonoma.edu.pe', '936193990', 'Av. Norte 84', 'activo', '2015-10-08', 'pregrado', 41, 1),
('e201724286', 'Sandra', 'Perez Flores', '42868828', 'DNI', '2002-01-17', 'F', 'sandra.perez828@mail.com', 'e201724286@autonoma.edu.pe', '962475107', 'Av. Norte 577', 'inactivo', '2017-09-04', 'pregrado', 16, 1),
('e202413995', 'Carmen', 'Herrera Torres', '39958838', 'DNI', '1996-07-17', 'F', 'carmen.herrera838@mail.com', 'e202413995@autonoma.edu.pe', '954278498', 'Av. Principal 684', 'graduado', '2024-11-10', 'pregrado', 71, 1),
('e202412872', 'Jorge', 'Huaman Perez', '28728463', 'DNI', '1997-08-03', 'M', 'jorge.huaman463@mail.com', 'e202412872@autonoma.edu.pe', '982449353', 'Av. Central 650', 'graduado', '2024-12-23', 'pregrado', 21, 1),
('e201512375', 'Luis', 'Castro Sanchez', '23756669', 'DNI', '2001-03-16', 'M', 'luis.castro669@mail.com', 'e201512375@autonoma.edu.pe', '952427868', 'Av. Principal 115', 'activo', '2015-06-30', 'posgrado', 11, 1),
('e201628319', 'Daniel', 'Torres Vargas', '83197857', 'DNI', '2007-05-24', 'M', 'daniel.torres857@mail.com', 'e201628319@autonoma.edu.pe', '920450533', 'Av. Central 106', 'activo', '2016-08-29', 'pregrado', 31, 1),
('e202312166', 'Jorge', 'Herrera Flores', '21668732', 'DNI', '1998-08-24', 'M', 'jorge.herrera732@mail.com', 'e202312166@autonoma.edu.pe', '960256342', 'Jr. Las Flores 392', 'retirado', '2023-12-21', 'posgrado', 16, 1),
('e201818925', 'Daniel', 'Herrera Rojas', '89254563', 'DNI', '2002-11-04', 'M', 'daniel.herrera563@mail.com', 'e201818925@autonoma.edu.pe', '930365414', 'Av. Mar 657', 'activo', '2018-06-04', 'pregrado', 41, 1),
('e201726662', 'Maria', 'Quispe Herrera', '66629388', 'DNI', '2000-11-09', 'F', 'maria.quispe388@mail.com', 'e201726662@autonoma.edu.pe', '901965569', 'Calle Olivos 119', 'activo', '2017-01-01', 'pregrado', 21, 1),
('e202511426', 'Victor', 'Sanchez Garcia', '14265799', 'DNI', '2006-08-30', 'M', 'victor.sanchez799@mail.com', 'e202511426@autonoma.edu.pe', '956159514', 'Calle Olivos 317', 'activo', '2025-05-19', 'pregrado', 21, 1),
('e202211399', 'Jose', 'Sanchez Castro', '13999315', 'DNI', '2003-07-03', 'M', 'jose.sanchez315@mail.com', 'e202211399@autonoma.edu.pe', '999468044', 'Av. Sol 441', 'activo', '2022-08-06', 'pregrado', 26, 1),
('e202022257', 'Martha', 'Rojas Castro', '22575562', 'DNI', '1999-10-17', 'F', 'martha.rojas562@mail.com', 'e202022257@autonoma.edu.pe', '921489513', 'Av. Central 318', 'activo', '2020-09-24', 'pregrado', 1, 1),
('e202023934', 'Jose', 'Rojas Vargas', '39345092', 'DNI', '1996-08-19', 'M', 'jose.rojas092@mail.com', 'e202023934@autonoma.edu.pe', '993676320', 'Jr. Las Flores 798', 'activo', '2020-02-09', 'pregrado', 41, 1),
('e202014122', 'Maria', 'Cruz Flores', '41227216', 'DNI', '1997-09-21', 'F', 'maria.cruz216@mail.com', 'e202014122@autonoma.edu.pe', '978895798', 'Jr. Pinos 851', 'retirado', '2020-02-13', 'pregrado', 11, 1),
('e202427782', 'Martha', 'Perez Diaz', '77827638', 'DNI', '2000-07-18', 'F', 'martha.perez638@mail.com', 'e202427782@autonoma.edu.pe', '987347143', 'Psje. Las Rosas 344', 'activo', '2024-06-02', 'pregrado', 11, 1),
('e202219080', 'Jose', 'Sanchez Ramirez', '90801586', 'DNI', '1998-06-05', 'M', 'jose.sanchez586@mail.com', 'e202219080@autonoma.edu.pe', '916658760', 'Av. Sol 853', 'activo', '2022-12-03', 'posgrado', 56, 1),
('e201921356', 'Daniel', 'Herrera Diaz', '13561597', 'DNI', '2007-11-30', 'M', 'daniel.herrera597@mail.com', 'e201921356@autonoma.edu.pe', '905466889', 'Av. Sol 500', 'activo', '2019-04-08', 'pregrado', 1, 1),
('e202318532', 'Elena', 'Castro Castro', '85329037', 'DNI', '2004-01-26', 'F', 'elena.castro037@mail.com', 'e202318532@autonoma.edu.pe', '972980699', 'Av. Central 28', 'activo', '2023-02-14', 'pregrado', 36, 1),
('e201723668', 'Juan', 'Perez Sanchez', '36687537', 'DNI', '2002-05-05', 'M', 'juan.perez537@mail.com', 'e201723668@autonoma.edu.pe', '955646417', 'Av. Principal 768', 'activo', '2017-05-16', 'posgrado', 26, 1),
('e202319722', 'Martin', 'Quispe Diaz', '97226012', 'DNI', '1995-11-26', 'M', 'martin.quispe012@mail.com', 'e202319722@autonoma.edu.pe', '933092327', 'Av. Central 118', 'activo', '2023-06-17', 'pregrado', 21, 1),
('e202318314', 'Carmen', 'Vargas Vargas', '83140807', 'DNI', '1997-07-27', 'F', 'carmen.vargas807@mail.com', 'e202318314@autonoma.edu.pe', '941904966', 'Av. Sol 78', 'activo', '2023-09-21', 'pregrado', 16, 1),
('e202316630', 'Victor', 'Diaz Perez', '66306997', 'DNI', '1997-09-18', 'M', 'victor.diaz997@mail.com', 'e202316630@autonoma.edu.pe', '958651850', 'Jr. Pinos 843', 'activo', '2023-12-06', 'pregrado', 26, 1),
('e202323958', 'Silvia', 'Huaman Sanchez', '39587039', 'DNI', '1998-12-13', 'F', 'silvia.huaman039@mail.com', 'e202323958@autonoma.edu.pe', '998776945', 'Av. Sol 851', 'suspendido', '2023-03-25', 'pregrado', 36, 1),
('e201817029', 'Raul', 'Rojas Vargas', '70291817', 'DNI', '2003-07-02', 'M', 'raul.rojas817@mail.com', 'e201817029@autonoma.edu.pe', '975273545', 'Psje. Las Rosas 902', 'activo', '2018-10-09', 'posgrado', 41, 1),
('e202328908', 'Fernando', 'Flores Quispe', '89089901', 'DNI', '2000-05-31', 'M', 'fernando.flores901@mail.com', 'e202328908@autonoma.edu.pe', '978377701', 'Psje. Las Rosas 227', 'activo', '2023-01-28', 'pregrado', 71, 1),
('e201924733', 'Martha', 'Cruz Cruz', '47338124', 'DNI', '2002-09-17', 'F', 'martha.cruz124@mail.com', 'e201924733@autonoma.edu.pe', '957444313', 'Av. Mar 123', 'activo', '2019-10-09', 'posgrado', 11, 1),
('e202321087', 'Jose', 'Ramirez Rojas', '10872248', 'DNI', '2001-03-15', 'M', 'jose.ramirez248@mail.com', 'e202321087@autonoma.edu.pe', '913435240', 'Calle Olivos 130', 'activo', '2023-02-15', 'posgrado', 41, 1),
('e201613142', 'Silvia', 'Huaman Castro', '31429110', 'DNI', '2006-01-04', 'F', 'silvia.huaman110@mail.com', 'e201613142@autonoma.edu.pe', '994777520', 'Psje. Las Rosas 964', 'graduado', '2016-02-25', 'pregrado', 6, 1),
('e201616672', 'Martha', 'Quispe Vargas', '66722344', 'DNI', '1996-03-15', 'F', 'martha.quispe344@mail.com', 'e201616672@autonoma.edu.pe', '994131869', 'Av. Norte 810', 'activo', '2016-09-13', 'pregrado', 31, 1),
('e201815566', 'Sandra', 'Rojas Perez', '55667651', 'DNI', '2004-08-13', 'F', 'sandra.rojas651@mail.com', 'e201815566@autonoma.edu.pe', '991334123', 'Calle Luna 566', 'activo', '2018-06-04', 'pregrado', 36, 1),
('e202224729', 'Lucia', 'Garcia Flores', '47295260', 'DNI', '2001-06-18', 'F', 'lucia.garcia260@mail.com', 'e202224729@autonoma.edu.pe', '971349361', 'Calle Olivos 231', 'activo', '2022-12-05', 'posgrado', 11, 1),
('e202123086', 'Juan', 'Huaman Diaz', '30868105', 'DNI', '2001-11-24', 'M', 'juan.huaman105@mail.com', 'e202123086@autonoma.edu.pe', '971746488', 'Av. Bosque 449', 'activo', '2021-09-03', 'pregrado', 31, 1),
('e201713889', 'Paola', 'Perez Garcia', '38898923', 'DNI', '1997-01-18', 'F', 'paola.perez923@mail.com', 'e201713889@autonoma.edu.pe', '949027874', 'Calle Luna 600', 'activo', '2017-07-26', 'pregrado', 6, 1),
('e202215517', 'Elena', 'Sanchez Torres', '55176955', 'DNI', '2002-03-15', 'F', 'elena.sanchez955@mail.com', 'e202215517@autonoma.edu.pe', '925674680', 'Av. Bosque 91', 'activo', '2022-07-07', 'pregrado', 31, 1),
('e201912371', 'Martin', 'Guzman Cruz', '23718431', 'DNI', '2005-05-12', 'M', 'martin.guzman431@mail.com', 'e201912371@autonoma.edu.pe', '938597703', 'Psje. Las Rosas 563', 'activo', '2019-08-20', 'pregrado', 36, 1),
('e202212244', 'Juan', 'Castro Vargas', '22448136', 'DNI', '2000-05-14', 'M', 'juan.castro136@mail.com', 'e202212244@autonoma.edu.pe', '948086131', 'Av. Bosque 970', 'activo', '2022-12-17', 'pregrado', 36, 1),
('e202426099', 'Adriana', 'Ramirez Perez', '60992979', 'DNI', '2004-04-26', 'F', 'adriana.ramirez979@mail.com', 'e202426099@autonoma.edu.pe', '973782639', 'Calle Olivos 765', 'retirado', '2024-05-12', 'posgrado', 21, 1),
('e201712298', 'Elena', 'Herrera Diaz', '22981052', 'DNI', '2006-05-22', 'F', 'elena.herrera052@mail.com', 'e201712298@autonoma.edu.pe', '944997278', 'Av. Bosque 354', 'activo', '2017-12-30', 'pregrado', 31, 1),
('e202215818', 'Sandra', 'Torres Guzman', '58181396', 'DNI', '1999-03-26', 'F', 'sandra.torres396@mail.com', 'e202215818@autonoma.edu.pe', '996360576', 'Jr. Pinos 680', 'activo', '2022-10-27', 'pregrado', 11, 1),
('e202415616', 'Maria', 'Huaman Cruz', '56164955', 'DNI', '2002-06-12', 'F', 'maria.huaman955@mail.com', 'e202415616@autonoma.edu.pe', '971870262', 'Jr. Las Flores 481', 'activo', '2024-10-02', 'pregrado', 56, 1),
('e202429103', 'Gabriela', 'Quispe Guzman', '91030736', 'DNI', '2002-05-15', 'F', 'gabriela.quispe736@mail.com', 'e202429103@autonoma.edu.pe', '957809134', 'Av. Sol 765', 'activo', '2024-07-23', 'posgrado', 71, 1),
('e202514550', 'Pedro', 'Huaman Ramirez', '45503389', 'DNI', '2001-09-19', 'M', 'pedro.huaman389@mail.com', 'e202514550@autonoma.edu.pe', '905045562', 'Av. Sol 544', 'activo', '2025-02-17', 'pregrado', 11, 1),
('e202111583', 'Carlos', 'Quispe Vargas', '15831819', 'DNI', '2003-07-31', 'M', 'carlos.quispe819@mail.com', 'e202111583@autonoma.edu.pe', '979237474', 'Av. Central 10', 'retirado', '2021-12-13', 'pregrado', 21, 1),
('e202227166', 'Luis', 'Rojas Torres', '71662963', 'DNI', '2001-09-16', 'M', 'luis.rojas963@mail.com', 'e202227166@autonoma.edu.pe', '947436713', 'Jr. Pinos 586', 'activo', '2022-03-02', 'pregrado', 21, 1),
('e201518197', 'Daniel', 'Castro Sanchez', '81971316', 'DNI', '2001-02-26', 'M', 'daniel.castro316@mail.com', 'e201518197@autonoma.edu.pe', '997439533', 'Av. Norte 257', 'activo', '2015-02-03', 'pregrado', 71, 1),
('e201822675', 'Martin', 'Quispe Herrera', '26753883', 'DNI', '1995-11-19', 'M', 'martin.quispe883@mail.com', 'e201822675@autonoma.edu.pe', '909521456', 'Calle Luna 206', 'activo', '2018-06-19', 'pregrado', 26, 1),
('e202426080', 'Veronica', 'Huaman Perez', '60806024', 'DNI', '2005-10-22', 'F', 'veronica.huaman024@mail.com', 'e202426080@autonoma.edu.pe', '951712368', 'Av. Mar 93', 'activo', '2024-01-17', 'pregrado', 41, 1),
('e202122057', 'Pedro', 'Torres Castro', '20576383', 'DNI', '2000-11-17', 'M', 'pedro.torres383@mail.com', 'e202122057@autonoma.edu.pe', '951370985', 'Av. Norte 227', 'activo', '2021-07-22', 'pregrado', 36, 1),
('e201518409', 'Gabriela', 'Sanchez Quispe', '84093639', 'DNI', '1998-02-19', 'F', 'gabriela.sanchez639@mail.com', 'e201518409@autonoma.edu.pe', '947113826', 'Av. Bosque 380', 'activo', '2015-07-05', 'pregrado', 41, 1),
('e202424934', 'Paola', 'Ramirez Ramirez', '49349722', 'DNI', '1998-06-19', 'F', 'paola.ramirez722@mail.com', 'e202424934@autonoma.edu.pe', '917964053', 'Av. Bosque 456', 'suspendido', '2024-12-05', 'posgrado', 6, 1),
('e201529437', 'Adriana', 'Herrera Castro', '94374605', 'DNI', '2003-01-17', 'F', 'adriana.herrera605@mail.com', 'e201529437@autonoma.edu.pe', '943171390', 'Av. Principal 806', 'activo', '2015-09-06', 'posgrado', 56, 1),
('e201719301', 'Luis', 'Guzman Diaz', '93016315', 'DNI', '2007-06-07', 'M', 'luis.guzman315@mail.com', 'e201719301@autonoma.edu.pe', '935290422', 'Calle Olivos 257', 'activo', '2017-04-28', 'pregrado', 1, 1),
('e202125853', 'Juan', 'Torres Diaz', '58537831', 'DNI', '2000-05-03', 'M', 'juan.torres831@mail.com', 'e202125853@autonoma.edu.pe', '902402681', 'Jr. Las Flores 488', 'activo', '2021-08-08', 'pregrado', 56, 1),
('e202328749', 'Pedro', 'Cruz Flores', '87490893', 'DNI', '1995-12-22', 'M', 'pedro.cruz893@mail.com', 'e202328749@autonoma.edu.pe', '970076617', 'Av. Bosque 76', 'retirado', '2023-02-26', 'pregrado', 11, 1),
('e202223580', 'Carlos', 'Perez Vargas', '35808537', 'DNI', '2007-04-20', 'M', 'carlos.perez537@mail.com', 'e202223580@autonoma.edu.pe', '969847896', 'Jr. Las Flores 813', 'activo', '2022-12-26', 'posgrado', 71, 1),
('e201921933', 'Ricardo', 'Rojas Herrera', '19335534', 'DNI', '2000-02-15', 'M', 'ricardo.rojas534@mail.com', 'e201921933@autonoma.edu.pe', '976615654', 'Av. Mar 977', 'activo', '2019-08-22', 'posgrado', 6, 1),
('e201621615', 'Daniel', 'Quispe Quispe', '16150444', 'DNI', '2004-09-07', 'M', 'daniel.quispe444@mail.com', 'e201621615@autonoma.edu.pe', '928098851', 'Jr. Pinos 363', 'retirado', '2016-01-31', 'posgrado', 31, 1),
('e201619875', 'Miguel', 'Vargas Perez', '98753260', 'DNI', '2002-11-20', 'M', 'miguel.vargas260@mail.com', 'e201619875@autonoma.edu.pe', '927315851', 'Psje. Las Rosas 588', 'activo', '2016-02-29', 'pregrado', 41, 1),
('e201514058', 'Hugo', 'Herrera Castro', '40587988', 'DNI', '2000-12-30', 'M', 'hugo.herrera988@mail.com', 'e201514058@autonoma.edu.pe', '944550229', 'Av. Central 411', 'activo', '2015-04-29', 'pregrado', 1, 1),
('e201924884', 'Victor', 'Cruz Flores', '48840994', 'DNI', '2003-06-09', 'M', 'victor.cruz994@mail.com', 'e201924884@autonoma.edu.pe', '952545991', 'Av. Principal 160', 'activo', '2019-09-16', 'pregrado', 71, 1),
('e202022070', 'Miguel', 'Rojas Castro', '20709497', 'DNI', '2004-07-05', 'M', 'miguel.rojas497@mail.com', 'e202022070@autonoma.edu.pe', '964381561', 'Psje. Las Rosas 695', 'activo', '2020-06-12', 'pregrado', 71, 1),
('e201514124', 'Maria', 'Flores Sanchez', '41244663', 'DNI', '1996-03-24', 'F', 'maria.flores663@mail.com', 'e201514124@autonoma.edu.pe', '943244510', 'Av. Bosque 765', 'activo', '2015-02-01', 'pregrado', 41, 1),
('e201522355', 'Fernando', 'Cruz Guzman', '23556182', 'DNI', '2002-12-11', 'M', 'fernando.cruz182@mail.com', 'e201522355@autonoma.edu.pe', '906071596', 'Av. Norte 415', 'activo', '2015-10-23', 'pregrado', 6, 1),
('e202426101', 'Maria', 'Torres Huaman', '61019678', 'DNI', '2005-04-27', 'F', 'maria.torres678@mail.com', 'e202426101@autonoma.edu.pe', '916136968', 'Jr. Las Flores 406', 'retirado', '2024-04-30', 'pregrado', 16, 1),
('e202214730', 'Claudia', 'Huaman Quispe', '47308985', 'DNI', '2006-06-13', 'F', 'claudia.huaman985@mail.com', 'e202214730@autonoma.edu.pe', '988355231', 'Calle Luna 263', 'activo', '2022-02-06', 'pregrado', 71, 1),
('e202027085', 'Carlos', 'Diaz Castro', '70855700', 'DNI', '2006-01-30', 'M', 'carlos.diaz700@mail.com', 'e202027085@autonoma.edu.pe', '999552717', 'Av. Bosque 647', 'activo', '2020-03-15', 'pregrado', 1, 1),
('e202019532', 'Adriana', 'Quispe Perez', '95320121', 'DNI', '2005-05-10', 'F', 'adriana.quispe121@mail.com', 'e202019532@autonoma.edu.pe', '905411998', 'Jr. Pinos 474', 'activo', '2020-01-26', 'posgrado', 1, 1),
('e201825896', 'Sandra', 'Diaz Vargas', '58966946', 'DNI', '1999-03-23', 'F', 'sandra.diaz946@mail.com', 'e201825896@autonoma.edu.pe', '982071518', 'Av. Central 177', 'activo', '2018-08-09', 'pregrado', 36, 1),
('e201923183', 'Andres', 'Torres Herrera', '31831063', 'DNI', '2001-05-06', 'M', 'andres.torres063@mail.com', 'e201923183@autonoma.edu.pe', '959051518', 'Av. Central 396', 'activo', '2019-05-06', 'pregrado', 71, 1),
('e202525968', 'Andres', 'Quispe Vargas', '59684848', 'DNI', '1998-03-04', 'M', 'andres.quispe848@mail.com', 'e202525968@autonoma.edu.pe', '946291486', 'Av. Central 811', 'activo', '2025-04-12', 'pregrado', 71, 1),
('e201915768', 'Martin', 'Castro Sanchez', '57683626', 'DNI', '2006-05-28', 'M', 'martin.castro626@mail.com', 'e201915768@autonoma.edu.pe', '954235733', 'Calle Luna 159', 'activo', '2019-01-22', 'pregrado', 6, 1),
('e202123811', 'Martin', 'Torres Herrera', '38119557', 'DNI', '1997-12-09', 'M', 'martin.torres557@mail.com', 'e202123811@autonoma.edu.pe', '922292706', 'Av. Mar 693', 'activo', '2021-09-12', 'posgrado', 56, 1),
('e201719994', 'Claudia', 'Ramirez Diaz', '99949389', 'DNI', '2005-01-25', 'F', 'claudia.ramirez389@mail.com', 'e201719994@autonoma.edu.pe', '947359774', 'Jr. Pinos 515', 'activo', '2017-08-16', 'posgrado', 16, 1),
('e202424583', 'Daniel', 'Perez Garcia', '45833156', 'DNI', '2005-10-11', 'M', 'daniel.perez156@mail.com', 'e202424583@autonoma.edu.pe', '981814124', 'Av. Bosque 928', 'activo', '2024-10-20', 'pregrado', 6, 1),
('e202519697', 'Daniel', 'Rojas Herrera', '96977837', 'DNI', '2002-11-03', 'M', 'daniel.rojas837@mail.com', 'e202519697@autonoma.edu.pe', '960685361', 'Av. Mar 230', 'activo', '2025-06-08', 'posgrado', 71, 1),
('e201821958', 'Claudia', 'Huaman Huaman', '19583482', 'DNI', '1995-11-10', 'F', 'claudia.huaman482@mail.com', 'e201821958@autonoma.edu.pe', '927790104', 'Av. Sol 856', 'activo', '2018-03-21', 'posgrado', 56, 1),
('e201819175', 'Ana', 'Diaz Perez', '91756179', 'DNI', '2000-04-30', 'F', 'ana.diaz179@mail.com', 'e201819175@autonoma.edu.pe', '903697117', 'Av. Norte 549', 'activo', '2018-05-18', 'pregrado', 16, 1),
('e201729522', 'Miguel', 'Sanchez Garcia', '95225343', 'DNI', '2002-11-30', 'M', 'miguel.sanchez343@mail.com', 'e201729522@autonoma.edu.pe', '921851888', 'Calle Olivos 568', 'activo', '2017-09-12', 'posgrado', 1, 1),
('e201913296', 'Elena', 'Perez Ramirez', '32969840', 'DNI', '1995-05-14', 'F', 'elena.perez840@mail.com', 'e201913296@autonoma.edu.pe', '953195205', 'Calle Olivos 347', 'graduado', '2019-01-02', 'pregrado', 71, 1),
('e202418169', 'Silvia', 'Rojas Castro', '81691040', 'DNI', '1999-02-02', 'F', 'silvia.rojas040@mail.com', 'e202418169@autonoma.edu.pe', '917043030', 'Av. Mar 956', 'activo', '2024-02-06', 'pregrado', 41, 1),
('e201824285', 'Lucia', 'Garcia Diaz', '42857966', 'DNI', '1999-04-15', 'F', 'lucia.garcia966@mail.com', 'e201824285@autonoma.edu.pe', '905415667', 'Jr. Pinos 348', 'inactivo', '2018-03-17', 'pregrado', 36, 1),
('e202313193', 'Sandra', 'Diaz Cruz', '31931511', 'DNI', '2000-12-24', 'F', 'sandra.diaz511@mail.com', 'e202313193@autonoma.edu.pe', '961692845', 'Jr. Las Flores 82', 'activo', '2023-12-26', 'pregrado', 36, 1),
('e202017204', 'Carmen', 'Ramirez Rojas', '72043515', 'DNI', '2002-11-19', 'F', 'carmen.ramirez515@mail.com', 'e202017204@autonoma.edu.pe', '959640165', 'Calle Olivos 821', 'activo', '2020-01-06', 'pregrado', 1, 1),
('e201516092', 'Daniel', 'Vargas Castro', '60929647', 'DNI', '2004-10-29', 'M', 'daniel.vargas647@mail.com', 'e201516092@autonoma.edu.pe', '913556909', 'Calle Luna 696', 'activo', '2015-05-23', 'pregrado', 36, 1),
('e201924623', 'Hugo', 'Huaman Cruz', '46231783', 'DNI', '2003-03-26', 'M', 'hugo.huaman783@mail.com', 'e201924623@autonoma.edu.pe', '943102786', 'Calle Olivos 121', 'activo', '2019-06-19', 'pregrado', 36, 1),
('e201719589', 'Hugo', 'Perez Ramirez', '95899313', 'DNI', '2006-01-06', 'M', 'hugo.perez313@mail.com', 'e201719589@autonoma.edu.pe', '921727155', 'Jr. Las Flores 564', 'activo', '2017-03-30', 'posgrado', 11, 1),
('e201618475', 'Raul', 'Torres Cruz', '84752529', 'DNI', '2000-01-11', 'M', 'raul.torres529@mail.com', 'e201618475@autonoma.edu.pe', '923705895', 'Av. Bosque 823', 'inactivo', '2016-05-12', 'pregrado', 6, 1),
('e202023947', 'Miguel', 'Sanchez Ramirez', '39476249', 'DNI', '2005-09-26', 'M', 'miguel.sanchez249@mail.com', 'e202023947@autonoma.edu.pe', '969125177', 'Av. Central 530', 'activo', '2020-11-23', 'posgrado', 41, 1),
('e202515352', 'Raul', 'Huaman Sanchez', '53524491', 'DNI', '2006-04-12', 'M', 'raul.huaman491@mail.com', 'e202515352@autonoma.edu.pe', '918242253', 'Av. Mar 971', 'suspendido', '2025-03-19', 'posgrado', 6, 1),
('e201621750', 'Rosa', 'Castro Cruz', '17507864', 'DNI', '2001-02-26', 'F', 'rosa.castro864@mail.com', 'e201621750@autonoma.edu.pe', '998182992', 'Calle Luna 675', 'activo', '2016-05-27', 'posgrado', 26, 1),
('e201524074', 'Daniel', 'Guzman Garcia', '40742311', 'DNI', '1996-10-27', 'M', 'daniel.guzman311@mail.com', 'e201524074@autonoma.edu.pe', '939690784', 'Av. Central 980', 'activo', '2015-07-06', 'pregrado', 71, 1),
('e201621430', 'Lucia', 'Rojas Quispe', '14308421', 'DNI', '1996-05-05', 'F', 'lucia.rojas421@mail.com', 'e201621430@autonoma.edu.pe', '967735925', 'Av. Mar 752', 'inactivo', '2016-10-09', 'pregrado', 31, 1),
('e201625233', 'Raul', 'Torres Cruz', '52339391', 'DNI', '2007-08-07', 'M', 'raul.torres391@mail.com', 'e201625233@autonoma.edu.pe', '937147321', 'Av. Principal 298', 'suspendido', '2016-03-10', 'posgrado', 31, 1),
('e202526384', 'Daniel', 'Herrera Huaman', '63843426', 'DNI', '2002-05-06', 'M', 'daniel.herrera426@mail.com', 'e202526384@autonoma.edu.pe', '932787747', 'Av. Principal 93', 'suspendido', '2025-06-21', 'pregrado', 16, 1),
('e201824593', 'Hugo', 'Torres Garcia', '45935572', 'DNI', '1996-02-19', 'M', 'hugo.torres572@mail.com', 'e201824593@autonoma.edu.pe', '997480162', 'Psje. Las Rosas 745', 'activo', '2018-02-26', 'pregrado', 1, 1),
('e201921888', 'Maria', 'Vargas Cruz', '18883684', 'DNI', '1999-05-14', 'F', 'maria.vargas684@mail.com', 'e201921888@autonoma.edu.pe', '916878499', 'Jr. Las Flores 132', 'inactivo', '2019-01-24', 'pregrado', 26, 1),
('e201913831', 'Claudia', 'Huaman Flores', '38317637', 'DNI', '2006-06-02', 'F', 'claudia.huaman637@mail.com', 'e201913831@autonoma.edu.pe', '900257872', 'Av. Norte 915', 'activo', '2019-07-03', 'pregrado', 56, 1),
('e202128612', 'Carmen', 'Sanchez Vargas', '86125617', 'DNI', '2001-09-17', 'F', 'carmen.sanchez617@mail.com', 'e202128612@autonoma.edu.pe', '988879470', 'Av. Mar 340', 'activo', '2021-08-28', 'posgrado', 56, 1),
('e202125223', 'Claudia', 'Herrera Ramirez', '52235350', 'DNI', '1995-08-07', 'F', 'claudia.herrera350@mail.com', 'e202125223@autonoma.edu.pe', '949930972', 'Calle Olivos 645', 'activo', '2021-09-10', 'pregrado', 31, 1),
('e202113853', 'Daniel', 'Castro Flores', '38538251', 'DNI', '1995-09-16', 'M', 'daniel.castro251@mail.com', 'e202113853@autonoma.edu.pe', '930756263', 'Jr. Pinos 514', 'activo', '2021-06-03', 'posgrado', 1, 1),
('e202229797', 'Fernando', 'Flores Cruz', '97971488', 'DNI', '2002-04-16', 'M', 'fernando.flores488@mail.com', 'e202229797@autonoma.edu.pe', '986527858', 'Av. Mar 693', 'activo', '2022-06-05', 'pregrado', 71, 1),
('e201827700', 'Paola', 'Rojas Flores', '77005685', 'DNI', '2000-07-12', 'F', 'paola.rojas685@mail.com', 'e201827700@autonoma.edu.pe', '934437575', 'Calle Olivos 957', 'suspendido', '2018-02-16', 'pregrado', 21, 1),
('e202526310', 'Hugo', 'Castro Cruz', '63100814', 'DNI', '2003-07-08', 'M', 'hugo.castro814@mail.com', 'e202526310@autonoma.edu.pe', '952404157', 'Av. Central 263', 'activo', '2025-01-17', 'pregrado', 41, 1),
('e201619628', 'Sandra', 'Cruz Ramirez', '96282117', 'DNI', '2001-02-03', 'F', 'sandra.cruz117@mail.com', 'e201619628@autonoma.edu.pe', '999330833', 'Av. Principal 103', 'activo', '2016-07-16', 'pregrado', 6, 1),
('e201927158', 'Juan', 'Cruz Herrera', '71586053', 'DNI', '1998-07-17', 'M', 'juan.cruz053@mail.com', 'e201927158@autonoma.edu.pe', '973454019', 'Av. Sol 548', 'activo', '2019-07-25', 'posgrado', 1, 1),
('e202512917', 'Ricardo', 'Herrera Guzman', '29175900', 'DNI', '1998-12-11', 'M', 'ricardo.herrera900@mail.com', 'e202512917@autonoma.edu.pe', '967240049', 'Av. Norte 110', 'suspendido', '2025-06-22', 'pregrado', 36, 1),
('e202024555', 'Sandra', 'Huaman Guzman', '45551614', 'DNI', '2006-04-23', 'F', 'sandra.huaman614@mail.com', 'e202024555@autonoma.edu.pe', '931527420', 'Av. Mar 810', 'activo', '2020-04-01', 'pregrado', 16, 1),
('e202422874', 'Hugo', 'Guzman Castro', '28740864', 'DNI', '2004-02-04', 'M', 'hugo.guzman864@mail.com', 'e202422874@autonoma.edu.pe', '985161227', 'Av. Mar 959', 'activo', '2024-04-10', 'pregrado', 16, 1),
('e202114310', 'Claudia', 'Perez Torres', '43101783', 'DNI', '2001-10-09', 'F', 'claudia.perez783@mail.com', 'e202114310@autonoma.edu.pe', '945301742', 'Jr. Pinos 703', 'activo', '2021-07-13', 'posgrado', 21, 1),
('e202118534', 'Martin', 'Herrera Perez', '85345555', 'DNI', '2003-03-30', 'M', 'martin.herrera555@mail.com', 'e202118534@autonoma.edu.pe', '932727956', 'Calle Olivos 935', 'activo', '2021-11-22', 'pregrado', 71, 1),
('e202028234', 'Raul', 'Flores Castro', '82340307', 'DNI', '1996-11-01', 'M', 'raul.flores307@mail.com', 'e202028234@autonoma.edu.pe', '985191088', 'Av. Sol 587', 'activo', '2020-11-22', 'pregrado', 41, 1),
('e201624526', 'Ana', 'Castro Flores', '45264581', 'DNI', '2005-12-18', 'F', 'ana.castro581@mail.com', 'e201624526@autonoma.edu.pe', '907286790', 'Calle Olivos 474', 'activo', '2016-01-08', 'pregrado', 1, 1),
('e202118846', 'Lucia', 'Guzman Garcia', '88461803', 'DNI', '1999-11-21', 'F', 'lucia.guzman803@mail.com', 'e202118846@autonoma.edu.pe', '906518017', 'Av. Principal 294', 'activo', '2021-06-26', 'pregrado', 71, 1),
('e202426750', 'Elena', 'Herrera Sanchez', '67503414', 'DNI', '2005-01-22', 'F', 'elena.herrera414@mail.com', 'e202426750@autonoma.edu.pe', '961825128', 'Jr. Pinos 542', 'activo', '2024-10-01', 'posgrado', 1, 1),
('e201928832', 'Miguel', 'Rojas Castro', '88320463', 'DNI', '2007-03-19', 'M', 'miguel.rojas463@mail.com', 'e201928832@autonoma.edu.pe', '933752431', 'Av. Principal 829', 'activo', '2019-10-04', 'pregrado', 1, 1),
('e202016360', 'Jose', 'Quispe Quispe', '63606628', 'DNI', '1995-10-03', 'M', 'jose.quispe628@mail.com', 'e202016360@autonoma.edu.pe', '930673830', 'Calle Luna 516', 'inactivo', '2020-01-03', 'pregrado', 56, 1),
('e201725858', 'Paola', 'Vargas Diaz', '58586340', 'DNI', '2002-03-11', 'F', 'paola.vargas340@mail.com', 'e201725858@autonoma.edu.pe', '928364408', 'Av. Norte 901', 'activo', '2017-08-28', 'pregrado', 71, 1),
('e202523943', 'Adriana', 'Rojas Garcia', '39436733', 'DNI', '2002-09-22', 'F', 'adriana.rojas733@mail.com', 'e202523943@autonoma.edu.pe', '985662462', 'Calle Olivos 485', 'activo', '2025-07-23', 'pregrado', 11, 1),
('e201912856', 'Sandra', 'Garcia Cruz', '28566572', 'DNI', '2004-04-03', 'F', 'sandra.garcia572@mail.com', 'e201912856@autonoma.edu.pe', '963435175', 'Jr. Las Flores 549', 'activo', '2019-09-03', 'pregrado', 21, 1),
('e202417838', 'Gabriela', 'Vargas Vargas', '78387461', 'DNI', '1995-11-20', 'F', 'gabriela.vargas461@mail.com', 'e202417838@autonoma.edu.pe', '939837354', 'Av. Principal 217', 'suspendido', '2024-10-18', 'posgrado', 6, 1),
('e201917623', 'Sandra', 'Flores Ramirez', '76238574', 'DNI', '1999-08-03', 'F', 'sandra.flores574@mail.com', 'e201917623@autonoma.edu.pe', '985467854', 'Psje. Las Rosas 369', 'activo', '2019-06-13', 'pregrado', 6, 1),
('e201922220', 'Claudia', 'Guzman Torres', '22201654', 'DNI', '1999-07-23', 'F', 'claudia.guzman654@mail.com', 'e201922220@autonoma.edu.pe', '960932048', 'Av. Norte 594', 'activo', '2019-02-27', 'pregrado', 16, 1),
('e202021632', 'Rosa', 'Sanchez Vargas', '16323852', 'DNI', '2000-07-06', 'F', 'rosa.sanchez852@mail.com', 'e202021632@autonoma.edu.pe', '947772522', 'Calle Olivos 501', 'activo', '2020-08-07', 'posgrado', 71, 1),
('e202412471', 'Fernando', 'Garcia Guzman', '24716857', 'DNI', '1996-08-31', 'M', 'fernando.garcia857@mail.com', 'e202412471@autonoma.edu.pe', '906231203', 'Calle Olivos 467', 'activo', '2024-03-04', 'pregrado', 71, 1),
('e202023051', 'Gabriela', 'Rojas Garcia', '30514014', 'DNI', '1995-02-24', 'F', 'gabriela.rojas014@mail.com', 'e202023051@autonoma.edu.pe', '900848408', 'Av. Central 441', 'graduado', '2020-12-19', 'posgrado', 6, 1),
('e202129421', 'Fernando', 'Huaman Flores', '94214382', 'DNI', '1999-04-22', 'M', 'fernando.huaman382@mail.com', 'e202129421@autonoma.edu.pe', '954615679', 'Av. Sol 714', 'activo', '2021-12-13', 'pregrado', 6, 1),
('e202123147', 'Luis', 'Sanchez Sanchez', '31472420', 'DNI', '2003-06-17', 'M', 'luis.sanchez420@mail.com', 'e202123147@autonoma.edu.pe', '900217659', 'Jr. Las Flores 917', 'activo', '2021-03-13', 'pregrado', 16, 1),
('e202226666', 'Lucia', 'Garcia Herrera', '66661351', 'DNI', '1996-09-01', 'F', 'lucia.garcia351@mail.com', 'e202226666@autonoma.edu.pe', '989025039', 'Calle Luna 771', 'graduado', '2022-09-04', 'pregrado', 6, 1),
('e202429004', 'Carmen', 'Vargas Flores', '90048665', 'DNI', '2007-09-17', 'F', 'carmen.vargas665@mail.com', 'e202429004@autonoma.edu.pe', '985621850', 'Jr. Las Flores 448', 'activo', '2024-05-11', 'pregrado', 56, 1),
('e202321852', 'Claudia', 'Torres Garcia', '18526544', 'DNI', '2001-02-17', 'F', 'claudia.torres544@mail.com', 'e202321852@autonoma.edu.pe', '973586629', 'Av. Central 390', 'activo', '2023-10-15', 'pregrado', 16, 1),
('e202216164', 'Luis', 'Perez Huaman', '61642594', 'DNI', '2003-07-10', 'M', 'luis.perez594@mail.com', 'e202216164@autonoma.edu.pe', '965511047', 'Av. Mar 780', 'activo', '2022-12-25', 'pregrado', 11, 1),
('e201916122', 'Martha', 'Cruz Cruz', '61220073', 'DNI', '2006-06-29', 'F', 'martha.cruz073@mail.com', 'e201916122@autonoma.edu.pe', '901581995', 'Jr. Pinos 13', 'activo', '2019-07-30', 'pregrado', 6, 1),
('e201618997', 'Hugo', 'Cruz Huaman', '89978790', 'DNI', '2003-07-16', 'M', 'hugo.cruz790@mail.com', 'e201618997@autonoma.edu.pe', '944472126', 'Psje. Las Rosas 432', 'activo', '2016-11-25', 'pregrado', 26, 1),
('e202117282', 'Rosa', 'Ramirez Castro', '72820592', 'DNI', '2006-02-13', 'F', 'rosa.ramirez592@mail.com', 'e202117282@autonoma.edu.pe', '971240659', 'Jr. Pinos 824', 'graduado', '2021-08-29', 'pregrado', 31, 1),
('e202028101', 'Miguel', 'Torres Vargas', '81016525', 'DNI', '1999-07-04', 'M', 'miguel.torres525@mail.com', 'e202028101@autonoma.edu.pe', '926547935', 'Jr. Pinos 288', 'graduado', '2020-05-16', 'pregrado', 6, 1),
('e201524374', 'Hugo', 'Cruz Huaman', '43744231', 'DNI', '2007-05-04', 'M', 'hugo.cruz231@mail.com', 'e201524374@autonoma.edu.pe', '937416724', 'Av. Sol 259', 'activo', '2015-04-21', 'pregrado', 31, 1),
('e202028425', 'Pedro', 'Vargas Rojas', '84252722', 'DNI', '2003-12-28', 'M', 'pedro.vargas722@mail.com', 'e202028425@autonoma.edu.pe', '980589113', 'Av. Central 681', 'activo', '2020-12-28', 'pregrado', 1, 1),
('e201611154', 'Claudia', 'Torres Diaz', '11540956', 'DNI', '2004-08-27', 'F', 'claudia.torres956@mail.com', 'e201611154@autonoma.edu.pe', '914388899', 'Av. Sol 457', 'activo', '2016-03-09', 'pregrado', 71, 1),
('e201822537', 'Andres', 'Garcia Rojas', '25374874', 'DNI', '1997-05-06', 'M', 'andres.garcia874@mail.com', 'e201822537@autonoma.edu.pe', '911254573', 'Calle Olivos 495', 'activo', '2018-04-25', 'pregrado', 36, 1),
('e201528207', 'Ana', 'Perez Garcia', '82070937', 'DNI', '1997-07-31', 'F', 'ana.perez937@mail.com', 'e201528207@autonoma.edu.pe', '912382825', 'Calle Olivos 437', 'suspendido', '2015-04-03', 'pregrado', 31, 1),
('e201914581', 'Carlos', 'Castro Castro', '45812670', 'DNI', '2004-09-10', 'M', 'carlos.castro670@mail.com', 'e201914581@autonoma.edu.pe', '993796603', 'Av. Sol 286', 'activo', '2019-06-09', 'pregrado', 6, 1),
('e201929602', 'Raul', 'Guzman Cruz', '96028436', 'DNI', '1999-03-12', 'M', 'raul.guzman436@mail.com', 'e201929602@autonoma.edu.pe', '937147859', 'Jr. Pinos 626', 'activo', '2019-02-07', 'pregrado', 26, 1),
('e202515565', 'Paola', 'Huaman Guzman', '55657579', 'DNI', '2001-09-02', 'F', 'paola.huaman579@mail.com', 'e202515565@autonoma.edu.pe', '925134125', 'Calle Luna 524', 'activo', '2025-04-20', 'pregrado', 56, 1),
('e202212497', 'Patricia', 'Huaman Rojas', '24972279', 'DNI', '2007-01-20', 'F', 'patricia.huaman279@mail.com', 'e202212497@autonoma.edu.pe', '982742257', 'Av. Norte 55', 'graduado', '2022-10-11', 'posgrado', 36, 1),
('e202024939', 'Jose', 'Guzman Sanchez', '49392920', 'DNI', '2007-08-06', 'M', 'jose.guzman920@mail.com', 'e202024939@autonoma.edu.pe', '967677219', 'Av. Principal 815', 'activo', '2020-09-01', 'pregrado', 21, 1),
('e202126835', 'Fernando', 'Perez Huaman', '68353204', 'DNI', '2005-04-04', 'M', 'fernando.perez204@mail.com', 'e202126835@autonoma.edu.pe', '988191485', 'Calle Olivos 843', 'activo', '2021-05-05', 'pregrado', 36, 1),
('e201813122', 'Ricardo', 'Quispe Ramirez', '31227574', 'DNI', '2000-07-20', 'M', 'ricardo.quispe574@mail.com', 'e201813122@autonoma.edu.pe', '974517133', 'Av. Norte 706', 'activo', '2018-05-04', 'pregrado', 71, 1),
('e202417089', 'Carmen', 'Vargas Huaman', '70897765', 'DNI', '1999-08-20', 'F', 'carmen.vargas765@mail.com', 'e202417089@autonoma.edu.pe', '909584982', 'Av. Mar 721', 'activo', '2024-02-15', 'pregrado', 41, 1),
('e202511043', 'Carlos', 'Diaz Diaz', '10435578', 'DNI', '2004-03-25', 'M', 'carlos.diaz578@mail.com', 'e202511043@autonoma.edu.pe', '942232536', 'Av. Bosque 146', 'activo', '2025-04-21', 'pregrado', 31, 1),
('e201924535', 'Martha', 'Quispe Castro', '45351479', 'DNI', '1997-02-01', 'F', 'martha.quispe479@mail.com', 'e201924535@autonoma.edu.pe', '957759017', 'Av. Central 681', 'activo', '2019-07-09', 'posgrado', 41, 1),
('e202027718', 'Rosa', 'Sanchez Guzman', '77187530', 'DNI', '1999-10-02', 'F', 'rosa.sanchez530@mail.com', 'e202027718@autonoma.edu.pe', '954589297', 'Av. Mar 916', 'activo', '2020-07-19', 'pregrado', 6, 1),
('e201923397', 'Maria', 'Quispe Herrera', '33978249', 'DNI', '1998-07-18', 'F', 'maria.quispe249@mail.com', 'e201923397@autonoma.edu.pe', '906324241', 'Av. Central 370', 'activo', '2019-12-13', 'pregrado', 71, 1),
('e202317813', 'Juan', 'Sanchez Castro', '78139880', 'DNI', '2001-11-07', 'M', 'juan.sanchez880@mail.com', 'e202317813@autonoma.edu.pe', '961103712', 'Av. Norte 232', 'activo', '2023-02-21', 'pregrado', 1, 1),
('e202212428', 'Veronica', 'Quispe Guzman', '24282218', 'DNI', '2004-06-21', 'F', 'veronica.quispe218@mail.com', 'e202212428@autonoma.edu.pe', '971361115', 'Av. Mar 903', 'activo', '2022-10-13', 'pregrado', 11, 1),
('e202119392', 'Luis', 'Cruz Vargas', '93926371', 'DNI', '1995-03-11', 'M', 'luis.cruz371@mail.com', 'e202119392@autonoma.edu.pe', '975326973', 'Jr. Las Flores 919', 'activo', '2021-11-04', 'pregrado', 56, 1),
('e201725005', 'Elena', 'Sanchez Torres', '50056581', 'DNI', '1998-02-19', 'F', 'elena.sanchez581@mail.com', 'e201725005@autonoma.edu.pe', '913899940', 'Av. Central 897', 'activo', '2017-10-11', 'pregrado', 41, 1),
('e202319575', 'Victor', 'Sanchez Perez', '95758349', 'DNI', '1996-03-23', 'M', 'victor.sanchez349@mail.com', 'e202319575@autonoma.edu.pe', '976137918', 'Av. Principal 370', 'suspendido', '2023-10-16', 'pregrado', 56, 1),
('e202327813', 'Elena', 'Cruz Castro', '78137358', 'DNI', '1998-11-16', 'F', 'elena.cruz358@mail.com', 'e202327813@autonoma.edu.pe', '910910430', 'Av. Principal 972', 'activo', '2023-07-22', 'pregrado', 71, 1),
('e202219173', 'Patricia', 'Ramirez Sanchez', '91734598', 'DNI', '1996-11-06', 'F', 'patricia.ramirez598@mail.com', 'e202219173@autonoma.edu.pe', '941418328', 'Av. Mar 401', 'activo', '2022-03-08', 'pregrado', 71, 1),
('e201513669', 'Miguel', 'Ramirez Sanchez', '36697396', 'DNI', '2000-05-08', 'M', 'miguel.ramirez396@mail.com', 'e201513669@autonoma.edu.pe', '916179904', 'Av. Central 760', 'activo', '2015-08-26', 'pregrado', 1, 1),
('e201823051', 'Victor', 'Garcia Huaman', '30513739', 'DNI', '2006-02-18', 'M', 'victor.garcia739@mail.com', 'e201823051@autonoma.edu.pe', '925241056', 'Psje. Las Rosas 537', 'activo', '2018-11-21', 'pregrado', 56, 1),
('e201526018', 'Pedro', 'Rojas Cruz', '60185867', 'DNI', '2003-01-29', 'M', 'pedro.rojas867@mail.com', 'e201526018@autonoma.edu.pe', '992524191', 'Av. Sol 759', 'activo', '2015-08-16', 'pregrado', 1, 1),
('e202513168', 'Juan', 'Rojas Torres', '31682744', 'DNI', '2003-08-04', 'M', 'juan.rojas744@mail.com', 'e202513168@autonoma.edu.pe', '920863536', 'Av. Mar 278', 'graduado', '2025-04-27', 'pregrado', 6, 1),
('e201528239', 'Carlos', 'Flores Diaz', '82394227', 'DNI', '2006-07-27', 'M', 'carlos.flores227@mail.com', 'e201528239@autonoma.edu.pe', '917445187', 'Av. Principal 378', 'activo', '2015-07-08', 'pregrado', 21, 1),
('e202318118', 'Pedro', 'Torres Vargas', '81182864', 'DNI', '2006-01-24', 'M', 'pedro.torres864@mail.com', 'e202318118@autonoma.edu.pe', '983206038', 'Av. Mar 652', 'graduado', '2023-08-31', 'posgrado', 26, 1),
('e201611007', 'Raul', 'Castro Sanchez', '10076758', 'DNI', '2001-11-24', 'M', 'raul.castro758@mail.com', 'e201611007@autonoma.edu.pe', '983670241', 'Av. Principal 944', 'activo', '2016-03-01', 'pregrado', 31, 1),
('e202019038', 'Martha', 'Ramirez Quispe', '90388981', 'DNI', '1997-02-21', 'F', 'martha.ramirez981@mail.com', 'e202019038@autonoma.edu.pe', '961990623', 'Psje. Las Rosas 268', 'graduado', '2020-09-01', 'posgrado', 31, 1),
('e201515350', 'Elena', 'Rojas Perez', '53507489', 'DNI', '2000-03-28', 'F', 'elena.rojas489@mail.com', 'e201515350@autonoma.edu.pe', '929121277', 'Av. Mar 417', 'activo', '2015-11-02', 'pregrado', 16, 1),
('e201617557', 'Lucia', 'Rojas Perez', '75579548', 'DNI', '1997-09-09', 'F', 'lucia.rojas548@mail.com', 'e201617557@autonoma.edu.pe', '949035213', 'Av. Mar 406', 'activo', '2016-01-06', 'pregrado', 21, 1),
('e202111261', 'Juan', 'Sanchez Guzman', '12614124', 'DNI', '2005-02-21', 'M', 'juan.sanchez124@mail.com', 'e202111261@autonoma.edu.pe', '917121003', 'Calle Luna 203', 'graduado', '2021-03-27', 'pregrado', 71, 1),
('e201512501', 'Hugo', 'Vargas Perez', '25014631', 'DNI', '1996-09-06', 'M', 'hugo.vargas631@mail.com', 'e201512501@autonoma.edu.pe', '937215107', 'Av. Principal 173', 'suspendido', '2015-03-31', 'pregrado', 31, 1),
('e201625871', 'Maria', 'Sanchez Castro', '58718453', 'DNI', '2004-07-27', 'F', 'maria.sanchez453@mail.com', 'e201625871@autonoma.edu.pe', '932447209', 'Av. Norte 632', 'activo', '2016-12-08', 'pregrado', 31, 1),
('e201625127', 'Maria', 'Quispe Perez', '51273847', 'DNI', '2003-08-04', 'F', 'maria.quispe847@mail.com', 'e201625127@autonoma.edu.pe', '938380657', 'Calle Olivos 801', 'activo', '2016-07-16', 'posgrado', 41, 1),
('e201814213', 'Patricia', 'Perez Huaman', '42138745', 'DNI', '1995-08-02', 'F', 'patricia.perez745@mail.com', 'e201814213@autonoma.edu.pe', '904078593', 'Calle Luna 103', 'activo', '2018-07-30', 'pregrado', 41, 1),
('e201811777', 'Raul', 'Flores Vargas', '17774584', 'DNI', '2003-09-17', 'M', 'raul.flores584@mail.com', 'e201811777@autonoma.edu.pe', '923955905', 'Av. Norte 578', 'activo', '2018-12-24', 'posgrado', 36, 1),
('e201514232', 'Carmen', 'Rojas Garcia', '42329237', 'DNI', '1997-01-09', 'F', 'carmen.rojas237@mail.com', 'e201514232@autonoma.edu.pe', '993087059', 'Av. Sol 826', 'activo', '2015-08-19', 'pregrado', 26, 1),
('e202318614', 'Juan', 'Huaman Vargas', '86149359', 'DNI', '1998-03-06', 'M', 'juan.huaman359@mail.com', 'e202318614@autonoma.edu.pe', '985156915', 'Psje. Las Rosas 331', 'activo', '2023-09-07', 'pregrado', 31, 1),
('e202222057', 'Gabriela', 'Torres Huaman', '20570592', 'DNI', '2007-08-09', 'F', 'gabriela.torres592@mail.com', 'e202222057@autonoma.edu.pe', '939264422', 'Av. Principal 972', 'activo', '2022-10-11', 'pregrado', 56, 1),
('e202212149', 'Carlos', 'Vargas Torres', '21496211', 'DNI', '1999-12-15', 'M', 'carlos.vargas211@mail.com', 'e202212149@autonoma.edu.pe', '972513552', 'Av. Central 907', 'suspendido', '2022-03-04', 'pregrado', 71, 1),
('e201717522', 'Martha', 'Garcia Perez', '75228535', 'DNI', '1999-09-14', 'F', 'martha.garcia535@mail.com', 'e201717522@autonoma.edu.pe', '954100676', 'Calle Luna 906', 'activo', '2017-10-19', 'posgrado', 26, 1),
('e202211928', 'Ana', 'Guzman Rojas', '19289546', 'DNI', '2007-12-19', 'F', 'ana.guzman546@mail.com', 'e202211928@autonoma.edu.pe', '927104054', 'Jr. Las Flores 76', 'activo', '2022-04-20', 'posgrado', 11, 1),
('e202128149', 'Fernando', 'Herrera Quispe', '81498611', 'DNI', '2002-07-31', 'M', 'fernando.herrera611@mail.com', 'e202128149@autonoma.edu.pe', '906296201', 'Av. Mar 211', 'inactivo', '2021-08-30', 'pregrado', 41, 1),
('e201612687', 'Gabriela', 'Perez Perez', '26879290', 'DNI', '2000-04-29', 'F', 'gabriela.perez290@mail.com', 'e201612687@autonoma.edu.pe', '969872050', 'Jr. Pinos 90', 'activo', '2016-01-28', 'pregrado', 56, 1),
('e201622723', 'Rosa', 'Quispe Garcia', '27232410', 'DNI', '1999-08-23', 'F', 'rosa.quispe410@mail.com', 'e201622723@autonoma.edu.pe', '917146774', 'Jr. Las Flores 658', 'activo', '2016-11-30', 'pregrado', 31, 1),
('e201929855', 'Carmen', 'Rojas Garcia', '98550256', 'DNI', '2000-11-26', 'F', 'carmen.rojas256@mail.com', 'e201929855@autonoma.edu.pe', '943490211', 'Av. Central 353', 'graduado', '2019-12-07', 'pregrado', 56, 1),
('e202427379', 'Fernando', 'Garcia Guzman', '73791320', 'DNI', '2003-09-07', 'M', 'fernando.garcia320@mail.com', 'e202427379@autonoma.edu.pe', '987937416', 'Av. Principal 515', 'activo', '2024-03-06', 'pregrado', 56, 1),
('e201618379', 'Luis', 'Diaz Rojas', '83793389', 'DNI', '1998-11-17', 'M', 'luis.diaz389@mail.com', 'e201618379@autonoma.edu.pe', '932061632', 'Av. Norte 265', 'activo', '2016-11-15', 'pregrado', 6, 1),
('e201823216', 'Ricardo', 'Cruz Sanchez', '32162965', 'DNI', '2007-05-20', 'M', 'ricardo.cruz965@mail.com', 'e201823216@autonoma.edu.pe', '987099861', 'Jr. Pinos 154', 'activo', '2018-08-28', 'pregrado', 6, 1),
('e202424557', 'Hugo', 'Diaz Quispe', '45575298', 'DNI', '2001-06-01', 'M', 'hugo.diaz298@mail.com', 'e202424557@autonoma.edu.pe', '964679970', 'Calle Luna 283', 'activo', '2024-09-23', 'pregrado', 71, 1),
('e202218082', 'Maria', 'Sanchez Herrera', '80823176', 'DNI', '2002-06-08', 'F', 'maria.sanchez176@mail.com', 'e202218082@autonoma.edu.pe', '907450544', 'Psje. Las Rosas 864', 'activo', '2022-09-29', 'pregrado', 6, 1),
('e202329141', 'Carlos', 'Perez Ramirez', '91415657', 'DNI', '2004-12-08', 'M', 'carlos.perez657@mail.com', 'e202329141@autonoma.edu.pe', '946913736', 'Av. Bosque 778', 'activo', '2023-09-06', 'pregrado', 1, 1),
('e201916679', 'Luis', 'Perez Ramirez', '66792612', 'DNI', '2006-05-14', 'M', 'luis.perez612@mail.com', 'e201916679@autonoma.edu.pe', '989023303', 'Av. Principal 468', 'activo', '2019-07-11', 'pregrado', 16, 1),
('e201913842', 'Elena', 'Guzman Rojas', '38427073', 'DNI', '2006-04-30', 'F', 'elena.guzman073@mail.com', 'e201913842@autonoma.edu.pe', '903579727', 'Av. Norte 565', 'activo', '2019-06-14', 'pregrado', 21, 1),
('e201618238', 'Miguel', 'Garcia Sanchez', '82383095', 'DNI', '1996-02-11', 'M', 'miguel.garcia095@mail.com', 'e201618238@autonoma.edu.pe', '933346800', 'Av. Bosque 934', 'activo', '2016-10-29', 'pregrado', 1, 1),
('e202223699', 'Miguel', 'Vargas Diaz', '36998038', 'DNI', '2001-11-07', 'M', 'miguel.vargas038@mail.com', 'e202223699@autonoma.edu.pe', '966574374', 'Av. Central 534', 'graduado', '2022-12-29', 'pregrado', 6, 1),
('e202125183', 'Fernando', 'Castro Guzman', '51837852', 'DNI', '2003-05-24', 'M', 'fernando.castro852@mail.com', 'e202125183@autonoma.edu.pe', '941715454', 'Psje. Las Rosas 672', 'activo', '2021-04-18', 'posgrado', 21, 1),
('e202516355', 'Carlos', 'Cruz Diaz', '63551839', 'DNI', '2000-05-22', 'M', 'carlos.cruz839@mail.com', 'e202516355@autonoma.edu.pe', '996520744', 'Jr. Pinos 415', 'activo', '2025-02-02', 'pregrado', 56, 1),
('e202229722', 'Andres', 'Ramirez Ramirez', '97225156', 'DNI', '1999-12-27', 'M', 'andres.ramirez156@mail.com', 'e202229722@autonoma.edu.pe', '958428241', 'Av. Bosque 132', 'activo', '2022-09-12', 'pregrado', 41, 1),
('e201726011', 'Martin', 'Herrera Torres', '60119651', 'DNI', '1997-01-01', 'M', 'martin.herrera651@mail.com', 'e201726011@autonoma.edu.pe', '934655494', 'Av. Bosque 872', 'activo', '2017-06-29', 'pregrado', 71, 1),
('e201626880', 'Pedro', 'Herrera Flores', '68800797', 'DNI', '2006-03-23', 'M', 'pedro.herrera797@mail.com', 'e201626880@autonoma.edu.pe', '984602235', 'Jr. Pinos 584', 'retirado', '2016-05-05', 'posgrado', 11, 1),
('e202027946', 'Veronica', 'Ramirez Huaman', '79467853', 'DNI', '1996-10-24', 'F', 'veronica.ramirez853@mail.com', 'e202027946@autonoma.edu.pe', '925007432', 'Av. Norte 783', 'activo', '2020-06-20', 'pregrado', 6, 1),
('e201927059', 'Hugo', 'Sanchez Castro', '70597444', 'DNI', '2004-08-18', 'M', 'hugo.sanchez444@mail.com', 'e201927059@autonoma.edu.pe', '976008350', 'Av. Mar 776', 'graduado', '2019-07-11', 'pregrado', 71, 1),
('e202222624', 'Martin', 'Ramirez Flores', '26240908', 'DNI', '2000-01-28', 'M', 'martin.ramirez908@mail.com', 'e202222624@autonoma.edu.pe', '942168942', 'Jr. Las Flores 844', 'activo', '2022-10-11', 'posgrado', 36, 1),
('e201824327', 'Patricia', 'Herrera Castro', '43273328', 'DNI', '1998-01-01', 'F', 'patricia.herrera328@mail.com', 'e201824327@autonoma.edu.pe', '953260332', 'Av. Sol 752', 'activo', '2018-11-04', 'pregrado', 6, 1),
('e201924015', 'Silvia', 'Castro Diaz', '40158366', 'DNI', '1995-11-03', 'F', 'silvia.castro366@mail.com', 'e201924015@autonoma.edu.pe', '989090100', 'Jr. Las Flores 427', 'activo', '2019-03-17', 'pregrado', 21, 1),
('e201821859', 'Silvia', 'Huaman Flores', '18593410', 'DNI', '1995-03-18', 'F', 'silvia.huaman410@mail.com', 'e201821859@autonoma.edu.pe', '918499261', 'Calle Olivos 737', 'activo', '2018-05-18', 'pregrado', 6, 1),
('e202415537', 'Rosa', 'Vargas Flores', '55377076', 'DNI', '2000-11-24', 'F', 'rosa.vargas076@mail.com', 'e202415537@autonoma.edu.pe', '956420873', 'Av. Bosque 339', 'activo', '2024-04-28', 'pregrado', 6, 1),
('e201611282', 'Daniel', 'Vargas Castro', '12823170', 'DNI', '2006-01-30', 'M', 'daniel.vargas170@mail.com', 'e201611282@autonoma.edu.pe', '981143744', 'Av. Bosque 52', 'activo', '2016-09-02', 'pregrado', 1, 1),
('e201918896', 'Elena', 'Diaz Castro', '88961459', 'DNI', '2002-01-05', 'F', 'elena.diaz459@mail.com', 'e201918896@autonoma.edu.pe', '910022557', 'Av. Norte 275', 'retirado', '2019-10-11', 'pregrado', 26, 1),
('e201828434', 'Luis', 'Sanchez Sanchez', '84346088', 'DNI', '2005-03-28', 'M', 'luis.sanchez088@mail.com', 'e201828434@autonoma.edu.pe', '976212021', 'Jr. Pinos 934', 'activo', '2018-01-18', 'pregrado', 71, 1),
('e202114088', 'Carmen', 'Vargas Sanchez', '40885476', 'DNI', '2003-01-16', 'F', 'carmen.vargas476@mail.com', 'e202114088@autonoma.edu.pe', '927716701', 'Psje. Las Rosas 671', 'activo', '2021-11-09', 'pregrado', 71, 1),
('e202018897', 'Martin', 'Guzman Torres', '88979095', 'DNI', '2006-08-23', 'M', 'martin.guzman095@mail.com', 'e202018897@autonoma.edu.pe', '963756289', 'Av. Principal 12', 'activo', '2020-11-12', 'pregrado', 36, 1),
('e201813955', 'Veronica', 'Huaman Quispe', '39557077', 'DNI', '2006-01-10', 'F', 'veronica.huaman077@mail.com', 'e201813955@autonoma.edu.pe', '954083866', 'Av. Sol 81', 'activo', '2018-08-06', 'pregrado', 36, 1),
('e201621096', 'Daniel', 'Rojas Rojas', '10965138', 'DNI', '2002-02-02', 'M', 'daniel.rojas138@mail.com', 'e201621096@autonoma.edu.pe', '901660880', 'Jr. Las Flores 811', 'activo', '2016-05-01', 'pregrado', 21, 1),
('e201911952', 'Martin', 'Castro Rojas', '19528530', 'DNI', '2002-08-24', 'M', 'martin.castro530@mail.com', 'e201911952@autonoma.edu.pe', '937589975', 'Av. Bosque 117', 'activo', '2019-01-28', 'pregrado', 1, 1),
('e202129470', 'Elena', 'Guzman Castro', '94705205', 'DNI', '2001-07-19', 'F', 'elena.guzman205@mail.com', 'e202129470@autonoma.edu.pe', '910272614', 'Av. Norte 201', 'activo', '2021-02-21', 'posgrado', 31, 1),
('e202321790', 'Pedro', 'Guzman Diaz', '17901903', 'DNI', '1999-04-11', 'M', 'pedro.guzman903@mail.com', 'e202321790@autonoma.edu.pe', '916091779', 'Calle Olivos 138', 'suspendido', '2023-01-14', 'pregrado', 1, 1),
('e202314072', 'Veronica', 'Vargas Rojas', '40728046', 'DNI', '2006-05-27', 'F', 'veronica.vargas046@mail.com', 'e202314072@autonoma.edu.pe', '992216995', 'Calle Olivos 903', 'activo', '2023-10-05', 'posgrado', 16, 1),
('e202411904', 'Patricia', 'Torres Perez', '19046318', 'DNI', '2005-02-26', 'F', 'patricia.torres318@mail.com', 'e202411904@autonoma.edu.pe', '926984858', 'Av. Central 223', 'activo', '2024-01-10', 'pregrado', 21, 1),
('e202021421', 'Sandra', 'Castro Huaman', '14216175', 'DNI', '1998-12-27', 'F', 'sandra.castro175@mail.com', 'e202021421@autonoma.edu.pe', '915879968', 'Psje. Las Rosas 899', 'graduado', '2020-08-25', 'pregrado', 41, 1),
('e202215434', 'Juan', 'Sanchez Huaman', '54349361', 'DNI', '1996-03-10', 'M', 'juan.sanchez361@mail.com', 'e202215434@autonoma.edu.pe', '934244204', 'Av. Sol 772', 'activo', '2022-07-08', 'pregrado', 36, 1),
('e202411951', 'Hugo', 'Guzman Castro', '19510312', 'DNI', '2007-08-08', 'M', 'hugo.guzman312@mail.com', 'e202411951@autonoma.edu.pe', '986384066', 'Jr. Pinos 980', 'activo', '2024-09-12', 'pregrado', 41, 1),
('e202127900', 'Juan', 'Ramirez Perez', '79008866', 'DNI', '1999-07-22', 'M', 'juan.ramirez866@mail.com', 'e202127900@autonoma.edu.pe', '935989334', 'Av. Bosque 182', 'inactivo', '2021-12-16', 'pregrado', 11, 1),
('e202124194', 'Ricardo', 'Garcia Sanchez', '41944441', 'DNI', '2001-04-05', 'M', 'ricardo.garcia441@mail.com', 'e202124194@autonoma.edu.pe', '922940572', 'Av. Principal 158', 'suspendido', '2021-03-29', 'pregrado', 71, 1),
('e201914737', 'Martha', 'Diaz Vargas', '47376585', 'DNI', '2007-05-04', 'F', 'martha.diaz585@mail.com', 'e201914737@autonoma.edu.pe', '958328182', 'Jr. Pinos 557', 'activo', '2019-01-06', 'pregrado', 16, 1),
('e201819978', 'Martin', 'Torres Torres', '99788677', 'DNI', '2003-02-03', 'M', 'martin.torres677@mail.com', 'e201819978@autonoma.edu.pe', '998780157', 'Av. Sol 927', 'activo', '2018-04-17', 'posgrado', 16, 1),
('e202517515', 'Martin', 'Herrera Torres', '75151231', 'DNI', '2003-07-22', 'M', 'martin.herrera231@mail.com', 'e202517515@autonoma.edu.pe', '964840858', 'Calle Olivos 457', 'activo', '2025-04-09', 'pregrado', 71, 1),
('e201613875', 'Andres', 'Cruz Quispe', '38754377', 'DNI', '1997-02-25', 'M', 'andres.cruz377@mail.com', 'e201613875@autonoma.edu.pe', '913361386', 'Av. Central 837', 'suspendido', '2016-11-16', 'pregrado', 11, 1),
('e201518237', 'Pedro', 'Ramirez Torres', '82374753', 'DNI', '1995-11-07', 'M', 'pedro.ramirez753@mail.com', 'e201518237@autonoma.edu.pe', '902481934', 'Jr. Pinos 398', 'activo', '2015-12-25', 'pregrado', 26, 1),
('e201512775', 'Ricardo', 'Castro Quispe', '27758595', 'DNI', '2006-12-30', 'M', 'ricardo.castro595@mail.com', 'e201512775@autonoma.edu.pe', '990158144', 'Av. Norte 89', 'activo', '2015-01-25', 'posgrado', 31, 1),
('e201618664', 'Veronica', 'Castro Garcia', '86644106', 'DNI', '2005-08-18', 'F', 'veronica.castro106@mail.com', 'e201618664@autonoma.edu.pe', '926842450', 'Calle Olivos 896', 'activo', '2016-10-02', 'pregrado', 1, 1),
('e201728733', 'Adriana', 'Cruz Quispe', '87337818', 'DNI', '2001-11-01', 'F', 'adriana.cruz818@mail.com', 'e201728733@autonoma.edu.pe', '936822239', 'Psje. Las Rosas 199', 'activo', '2017-05-10', 'pregrado', 56, 1),
('e202017344', 'Daniel', 'Diaz Herrera', '73440831', 'DNI', '2007-04-24', 'M', 'daniel.diaz831@mail.com', 'e202017344@autonoma.edu.pe', '941413975', 'Av. Mar 132', 'activo', '2020-03-04', 'pregrado', 21, 1),
('e202024261', 'Jorge', 'Flores Torres', '42614537', 'DNI', '2005-11-24', 'M', 'jorge.flores537@mail.com', 'e202024261@autonoma.edu.pe', '994929955', 'Jr. Pinos 173', 'activo', '2020-01-20', 'pregrado', 16, 1),
('e202227348', 'Lucia', 'Guzman Torres', '73481353', 'DNI', '1998-01-05', 'F', 'lucia.guzman353@mail.com', 'e202227348@autonoma.edu.pe', '977754781', 'Calle Luna 662', 'activo', '2022-08-15', 'pregrado', 11, 1),
('e202316463', 'Miguel', 'Ramirez Herrera', '64634663', 'DNI', '1996-09-18', 'M', 'miguel.ramirez663@mail.com', 'e202316463@autonoma.edu.pe', '908099693', 'Av. Principal 565', 'activo', '2023-02-27', 'posgrado', 41, 1),
('e201913555', 'Gabriela', 'Diaz Huaman', '35556386', 'DNI', '2003-03-16', 'F', 'gabriela.diaz386@mail.com', 'e201913555@autonoma.edu.pe', '994278816', 'Av. Mar 515', 'activo', '2019-05-27', 'pregrado', 56, 1),
('e201612266', 'Raul', 'Cruz Huaman', '22660194', 'DNI', '2005-01-03', 'M', 'raul.cruz194@mail.com', 'e201612266@autonoma.edu.pe', '999275037', 'Av. Sol 65', 'activo', '2016-10-14', 'pregrado', 71, 1),
('e201922300', 'Fernando', 'Herrera Diaz', '23009833', 'DNI', '2003-02-07', 'M', 'fernando.herrera833@mail.com', 'e201922300@autonoma.edu.pe', '970051844', 'Av. Norte 558', 'activo', '2019-05-09', 'pregrado', 31, 1),
('e202029844', 'Paola', 'Castro Herrera', '98447167', 'DNI', '1996-09-29', 'F', 'paola.castro167@mail.com', 'e202029844@autonoma.edu.pe', '963865577', 'Av. Norte 7', 'activo', '2020-10-17', 'pregrado', 11, 1),
('e201716785', 'Luis', 'Cruz Castro', '67854710', 'DNI', '2001-04-19', 'M', 'luis.cruz710@mail.com', 'e201716785@autonoma.edu.pe', '922591365', 'Jr. Las Flores 494', 'activo', '2017-05-16', 'pregrado', 56, 1),
('e201715755', 'Martin', 'Guzman Sanchez', '57553014', 'DNI', '1995-07-03', 'M', 'martin.guzman014@mail.com', 'e201715755@autonoma.edu.pe', '929922809', 'Calle Luna 58', 'activo', '2017-09-25', 'posgrado', 41, 1),
('e202426685', 'Paola', 'Vargas Castro', '66851760', 'DNI', '1995-06-02', 'F', 'paola.vargas760@mail.com', 'e202426685@autonoma.edu.pe', '913797723', 'Jr. Pinos 616', 'activo', '2024-11-07', 'pregrado', 11, 1),
('e202526517', 'Carmen', 'Ramirez Castro', '65177213', 'DNI', '2002-09-08', 'F', 'carmen.ramirez213@mail.com', 'e202526517@autonoma.edu.pe', '999136621', 'Av. Principal 208', 'activo', '2025-05-05', 'posgrado', 71, 1),
('e201627268', 'Veronica', 'Huaman Vargas', '72682989', 'DNI', '1997-02-27', 'F', 'veronica.huaman989@mail.com', 'e201627268@autonoma.edu.pe', '999088117', 'Av. Central 134', 'retirado', '2016-12-27', 'pregrado', 1, 1),
('e202221727', 'Adriana', 'Sanchez Torres', '17270733', 'DNI', '1995-12-22', 'F', 'adriana.sanchez733@mail.com', 'e202221727@autonoma.edu.pe', '937659916', 'Calle Luna 261', 'activo', '2022-10-28', 'pregrado', 6, 1),
('e201719770', 'Paola', 'Herrera Cruz', '97705310', 'DNI', '2004-03-01', 'F', 'paola.herrera310@mail.com', 'e201719770@autonoma.edu.pe', '900981806', 'Av. Central 211', 'activo', '2017-11-21', 'pregrado', 26, 1);


INSERT INTO Estudiante (codigo_estudiante, nombres, apellidos, documento_identidad, tipo_documento, fecha_nacimiento, sexo, email_personal, email_institucional, telefono, direccion, estado, fecha_ingreso, tipo_estudiante, id_carrera, id_sede)
VALUES
('e359141892', 'Irma', 'Tovar Llano', '20863665', 'DNI', '1986-08-04', 'M', 'irma.tovar665@mail.com', 'e359141892@autonoma.edu.pe', '920678223', 'Calle de Delfina Solsona 897', 'graduado', '2024-08-02', 'posgrado', 49, 2),
('e654064949', 'Encarnacion', 'Pavón Laguna', '65479672', 'DNI', '1992-09-25', 'M', 'encarnacion.pavón672@mail.com', 'e654064949@autonoma.edu.pe', '982131311', 'Paseo de Perlita Cardona 621', 'graduado', '2025-02-27', 'posgrado', 59, 2),
('e526954521', 'Jerónimo', 'Frías Alberdi', '72814673', 'DNI', '1990-08-11', 'M', 'jerónimo.frías673@mail.com', 'e526954521@autonoma.edu.pe', '961033718', 'Glorieta Vilma Tejedor 851', 'inactivo', '2019-06-04', 'pregrado', 17, 2),
('e783393657', 'Máxima', 'Sola Rebollo', '45558093', 'DNI', '1984-08-14', 'F', 'máxima.sola093@mail.com', 'e783393657@autonoma.edu.pe', '911515162', 'Callejón Rosaura Marti 827', 'inactivo', '2025-04-21', 'posgrado', 7, 2),
('e992804943', 'Macaria', 'Angulo Estévez', '54173743', 'DNI', '1989-11-30', 'M', 'macaria.angulo743@mail.com', 'e992804943@autonoma.edu.pe', '982560478', 'Acceso Sandra Ramis 413', 'retirado', '2022-10-03', 'posgrado', 12, 2),
('e432046390', 'Delia', 'Polo Navarrete', '42461653', 'DNI', '1999-12-17', 'F', 'delia.polo653@mail.com', 'e432046390@autonoma.edu.pe', '940866540', 'Rambla Ignacio Román 833', 'suspendido', '2016-03-06', 'posgrado', 59, 2),
('e598779430', 'Reyna', 'Zamorano Lladó', '18486876', 'DNI', '1987-10-29', 'M', 'reyna.zamorano876@mail.com', 'e598779430@autonoma.edu.pe', '972367894', 'C. de Joaquina Berrocal 39', 'inactivo', '2020-07-13', 'pregrado', 56, 2),
('e412967961', 'Julián', 'Sáez Giménez', '71905632', 'DNI', '1999-08-08', 'M', 'julián.sáez632@mail.com', 'e412967961@autonoma.edu.pe', '959059791', 'Urbanización Jacinto Figueras 251', 'suspendido', '2025-07-04', 'pregrado', 47, 2),
('e867751319', 'Wilfredo', 'Serrano Roig', '60302473', 'DNI', '2003-07-02', 'M', 'wilfredo.serrano473@mail.com', 'e867751319@autonoma.edu.pe', '951180908', 'Avenida de Jeremías Escamilla 616', 'inactivo', '2024-09-05', 'pregrado', 56, 2),
('e452717447', 'Narcisa', 'Peláez Vázquez', '89668387', 'DNI', '1990-05-09', 'M', 'narcisa.peláez387@mail.com', 'e452717447@autonoma.edu.pe', '986094017', 'Camino de Espiridión Peral 721', 'retirado', '2020-07-29', 'posgrado', 22, 2),
('e765618730', 'Manu', 'Prat Gual', '59387719', 'DNI', '2006-12-13', 'M', 'manu.prat719@mail.com', 'e765618730@autonoma.edu.pe', '999621480', 'C. de Nicanor Figuerola 937', 'retirado', '2025-01-15', 'posgrado', 32, 2),
('e913552479', 'Jose Francisco', 'Roman Cifuentes', '99222092', 'DNI', '1994-03-12', 'F', 'jose francisco.roman092@mail.com', 'e913552479@autonoma.edu.pe', '953761473', 'Paseo de Agustín Chico 390', 'retirado', '2022-05-03', 'posgrado', 76, 2),
('e213516450', 'Eloísa', 'Reina Comas', '96164968', 'DNI', '1999-03-03', 'M', 'eloísa.reina968@mail.com', 'e213516450@autonoma.edu.pe', '935768756', 'Acceso Pascual Barrera 697', 'inactivo', '2016-03-18', 'pregrado', 32, 2),
('e472440445', 'Florinda', 'Bernat Ríos', '28070406', 'DNI', '1993-05-22', 'F', 'florinda.bernat406@mail.com', 'e472440445@autonoma.edu.pe', '936192313', 'Calle Luis Miguel Blazquez 973', 'inactivo', '2022-06-02', 'posgrado', 7, 2),
('e769225237', 'Trini', 'Gálvez Barreda', '25375995', 'DNI', '1987-12-26', 'F', 'trini.gálvez995@mail.com', 'e769225237@autonoma.edu.pe', '983839981', 'Urbanización Ale Mercader 101', 'retirado', '2019-01-02', 'posgrado', 66, 2),
('e785211281', 'Estefanía', 'Cifuentes Roig', '20523463', 'DNI', '1993-02-13', 'M', 'estefanía.cifuentes463@mail.com', 'e785211281@autonoma.edu.pe', '925977263', 'Alameda Mariana Garcia 413', 'inactivo', '2021-11-05', 'posgrado', 53, 2),
('e357933005', 'Genoveva', 'Solana Barrio', '92694309', 'DNI', '1985-10-21', 'M', 'genoveva.solana309@mail.com', 'e357933005@autonoma.edu.pe', '982529163', 'Ronda de Sonia Escamilla 430', 'activo', '2021-06-04', 'pregrado', 68, 2),
('e390079306', 'María', 'Armengol Acosta', '16241997', 'DNI', '1997-01-27', 'M', 'maría.armengol997@mail.com', 'e390079306@autonoma.edu.pe', '959602445', 'Glorieta de Jose Manuel Bermúdez 169', 'retirado', '2020-08-07', 'pregrado', 17, 2),
('e522015575', 'Benigno', 'Gabaldón Rosell', '51159507', 'DNI', '2005-09-22', 'F', 'benigno.gabaldón507@mail.com', 'e522015575@autonoma.edu.pe', '903321114', 'Glorieta de Atilio Cabezas 730', 'inactivo', '2024-11-05', 'posgrado', 47, 2),
('e407827769', 'Obdulia', 'Manzanares Azorin', '11724611', 'DNI', '2002-04-13', 'M', 'obdulia.manzanares611@mail.com', 'e407827769@autonoma.edu.pe', '941819089', 'C. María Pilar Barberá 205', 'inactivo', '2019-09-18', 'pregrado', 56, 2),
('e193712643', 'Noemí', 'Gaya Barrio', '91367681', 'DNI', '1989-11-11', 'M', 'noemí.gaya681@mail.com', 'e193712643@autonoma.edu.pe', '970682153', 'Via de Severino Chacón 729', 'activo', '2024-07-23', 'posgrado', 27, 2),
('e767875955', 'María Fernanda', 'Perales Cáceres', '44530135', 'DNI', '1993-10-01', 'M', 'maría fernanda.perales135@mail.com', 'e767875955@autonoma.edu.pe', '961580051', 'Callejón de Carolina Quirós 772', 'activo', '2022-07-06', 'posgrado', 49, 2),
('e297131503', 'Renata', 'Simó Millán', '60250536', 'DNI', '1988-10-06', 'M', 'renata.simó536@mail.com', 'e297131503@autonoma.edu.pe', '959993605', 'Calle Adora Gordillo 697', 'retirado', '2025-06-11', 'posgrado', 7, 2),
('e242715826', 'Ovidio', 'Ojeda Milla', '46158871', 'DNI', '1987-05-17', 'F', 'ovidio.ojeda871@mail.com', 'e242715826@autonoma.edu.pe', '948876762', 'Callejón de Ana Belén Roma 143', 'inactivo', '2023-03-18', 'pregrado', 77, 2),
('e143511101', 'Nilo', 'Conesa Sarmiento', '81805288', 'DNI', '1998-12-13', 'F', 'nilo.conesa288@mail.com', 'e143511101@autonoma.edu.pe', '923398390', 'Pasadizo de Feliciano Camps 955', 'suspendido', '2022-04-24', 'posgrado', 32, 2),
('e236045180', 'Albert', 'Benítez Montenegro', '58008318', 'DNI', '2001-12-18', 'M', 'albert.benítez318@mail.com', 'e236045180@autonoma.edu.pe', '934857294', 'Calle de Eloísa Vendrell 642', 'graduado', '2016-12-29', 'posgrado', 42, 2),
('e193387964', 'Adoración', 'Madrid Mora', '79288425', 'DNI', '1985-08-28', 'M', 'adoración.madrid425@mail.com', 'e193387964@autonoma.edu.pe', '917126597', 'Cuesta de Gracia Castilla 938', 'graduado', '2022-02-07', 'pregrado', 80, 2),
('e748637600', 'Horacio', 'Romero Macias', '71066768', 'DNI', '1988-02-19', 'M', 'horacio.romero768@mail.com', 'e748637600@autonoma.edu.pe', '987592067', 'Camino Gabriela Cuenca 816', 'retirado', '2018-10-11', 'pregrado', 78, 2),
('e699055150', 'Noemí', 'Reina Nebot', '68004129', 'DNI', '2007-05-23', 'F', 'noemí.reina129@mail.com', 'e699055150@autonoma.edu.pe', '920300971', 'Avenida de Victoria Guerrero 637', 'inactivo', '2019-07-18', 'pregrado', 68, 2),
('e240954043', 'Mireia', 'Valcárcel Bejarano', '82127712', 'DNI', '1986-05-18', 'F', 'mireia.valcárcel712@mail.com', 'e240954043@autonoma.edu.pe', '972030589', 'Alameda de Julie Hoyos 457', 'graduado', '2016-01-20', 'pregrado', 66, 2),
('e950934015', 'Guillermo', 'Guitart Zabaleta', '77600192', 'DNI', '1985-05-19', 'F', 'guillermo.guitart192@mail.com', 'e950934015@autonoma.edu.pe', '944100221', 'Cuesta Adrián Azcona 787', 'activo', '2015-08-20', 'pregrado', 12, 2),
('e159779971', 'Loreto', 'Almazán Pellicer', '76478604', 'DNI', '1996-11-06', 'F', 'loreto.almazán604@mail.com', 'e159779971@autonoma.edu.pe', '918677513', 'Acceso de Joan Valero 214', 'graduado', '2023-09-25', 'pregrado', 49, 2),
('e543460062', 'Vanesa', 'Pedrosa Morell', '60530809', 'DNI', '2001-10-10', 'M', 'vanesa.pedrosa809@mail.com', 'e543460062@autonoma.edu.pe', '945895099', 'Vial de Amparo Garrido 580', 'retirado', '2019-11-29', 'posgrado', 47, 2),
('e971497090', 'Jose Luis', 'López Avilés', '24302976', 'DNI', '1992-02-08', 'F', 'jose luis.lópez976@mail.com', 'e971497090@autonoma.edu.pe', '929288857', 'Glorieta Angelino Dávila 117', 'suspendido', '2017-01-26', 'pregrado', 70, 2),
('e825777004', 'Viviana', 'Suarez Escamilla', '78749275', 'DNI', '2004-04-22', 'F', 'viviana.suarez275@mail.com', 'e825777004@autonoma.edu.pe', '989294431', 'Callejón Édgar Ferrer 354', 'retirado', '2022-09-18', 'posgrado', 79, 2),
('e946760355', 'Marta', 'Torrent Ballesteros', '22546738', 'DNI', '1996-09-24', 'F', 'marta.torrent738@mail.com', 'e946760355@autonoma.edu.pe', '957554492', 'Vial de Azeneth Cantero 231', 'retirado', '2020-09-04', 'posgrado', 59, 2),
('e478890543', 'Virgilio', 'Moraleda Arrieta', '95930596', 'DNI', '1995-09-26', 'F', 'virgilio.moraleda596@mail.com', 'e478890543@autonoma.edu.pe', '956642296', 'Vial de Maite Ibarra 867', 'inactivo', '2021-03-30', 'pregrado', 27, 2),
('e647749440', 'Sofía', 'Águila Lladó', '45853513', 'DNI', '1998-04-22', 'M', 'sofía.águila513@mail.com', 'e647749440@autonoma.edu.pe', '989488673', 'Ronda de Nando Gallego 735', 'suspendido', '2025-03-27', 'posgrado', 7, 2),
('e579845851', 'Cebrián', 'Valentín Querol', '59094420', 'DNI', '1995-07-04', 'M', 'cebrián.valentín420@mail.com', 'e579845851@autonoma.edu.pe', '929651261', 'Rambla de Clarisa Fernandez 80', 'inactivo', '2025-08-08', 'pregrado', 2, 2),
('e668751336', 'Adalberto', 'Andrés Julián', '52468217', 'DNI', '1988-06-20', 'M', 'adalberto.andrés217@mail.com', 'e668751336@autonoma.edu.pe', '910824606', 'Paseo Emelina Infante 322', 'activo', '2020-12-02', 'pregrado', 68, 2),
('e784189573', 'Rosa', 'Zorrilla Criado', '20990668', 'DNI', '2004-10-12', 'M', 'rosa.zorrilla668@mail.com', 'e784189573@autonoma.edu.pe', '949265913', 'Cañada José Murillo 174', 'retirado', '2017-04-10', 'posgrado', 32, 2),
('e418709245', 'Fanny', 'Mateos Roca', '95707495', 'DNI', '2002-01-14', 'M', 'fanny.mateos495@mail.com', 'e418709245@autonoma.edu.pe', '927092841', 'Glorieta Conrado Gelabert 285', 'inactivo', '2018-12-12', 'posgrado', 62, 2),
('e814330608', 'Amelia', 'Barros Navas', '33253187', 'DNI', '1989-04-15', 'F', 'amelia.barros187@mail.com', 'e814330608@autonoma.edu.pe', '987768558', 'Rambla de Febe Vega 614', 'inactivo', '2017-09-19', 'posgrado', 37, 2),
('e789923380', 'Alex', 'Plana Abellán', '34499134', 'DNI', '2003-07-14', 'M', 'alex.plana134@mail.com', 'e789923380@autonoma.edu.pe', '963153972', 'Urbanización Mario Mármol 48', 'suspendido', '2022-08-11', 'pregrado', 68, 2),
('e473963162', 'Valentina', 'Enríquez Pol', '48119748', 'DNI', '2007-03-13', 'F', 'valentina.enríquez748@mail.com', 'e473963162@autonoma.edu.pe', '968701216', 'Via de Berta Sanchez 732', 'inactivo', '2023-07-12', 'posgrado', 68, 2),
('e376305220', 'Candela', 'Francisco Marquez', '32315042', 'DNI', '1998-10-20', 'M', 'candela.francisco042@mail.com', 'e376305220@autonoma.edu.pe', '987747563', 'Calle Sol Zabala 420', 'graduado', '2017-02-06', 'pregrado', 22, 2),
('e927931970', 'Jacinta', 'Carvajal Campos', '47839440', 'DNI', '1988-12-17', 'M', 'jacinta.carvajal440@mail.com', 'e927931970@autonoma.edu.pe', '923899709', 'Plaza de Poncio Méndez 850', 'suspendido', '2021-02-14', 'posgrado', 64, 2),
('e565273632', 'Dimas', 'Valle Melero', '31466856', 'DNI', '2002-01-02', 'M', 'dimas.valle856@mail.com', 'e565273632@autonoma.edu.pe', '961703391', 'Pasaje Luisa Samper 708', 'suspendido', '2019-06-27', 'posgrado', 76, 2),
('e628868069', 'Lalo', 'Azcona Muñoz', '26249237', 'DNI', '1990-08-30', 'M', 'lalo.azcona237@mail.com', 'e628868069@autonoma.edu.pe', '963422275', 'Camino de Fabiana Segovia 905', 'retirado', '2024-09-01', 'pregrado', 80, 2),
('e243899306', 'Alcides', 'Llabrés Barba', '32093022', 'DNI', '1993-12-22', 'M', 'alcides.llabrés022@mail.com', 'e243899306@autonoma.edu.pe', '909664921', 'Acceso de Julio Torrents 138', 'retirado', '2023-01-04', 'posgrado', 42, 2),
('e316500482', 'Jose Ignacio', 'Baena Jódar', '43982469', 'DNI', '2003-11-27', 'F', 'jose ignacio.baena469@mail.com', 'e316500482@autonoma.edu.pe', '915200206', 'Acceso de Inocencio Fabregat 617', 'inactivo', '2021-10-29', 'posgrado', 66, 2),
('e709960367', 'Perla', 'Valentín Seco', '94490937', 'DNI', '1994-02-22', 'F', 'perla.valentín937@mail.com', 'e709960367@autonoma.edu.pe', '979816883', 'Plaza de Tomasa Solsona 248', 'suspendido', '2019-01-08', 'posgrado', 74, 2),
('e787527854', 'Verónica', 'Ibarra Vallés', '98275045', 'DNI', '1990-10-20', 'M', 'verónica.ibarra045@mail.com', 'e787527854@autonoma.edu.pe', '974010416', 'Camino Emma Sebastián 228', 'suspendido', '2018-03-21', 'posgrado', 68, 2),
('e202184026', 'Flavia', 'Chacón Águila', '82963638', 'DNI', '1996-08-23', 'F', 'flavia.chacón638@mail.com', 'e202184026@autonoma.edu.pe', '952337719', 'Calle Ale Grau 520', 'suspendido', '2022-08-19', 'pregrado', 56, 2),
('e565218292', 'Kike', 'Martín Cano', '84910193', 'DNI', '2007-02-18', 'F', 'kike.martín193@mail.com', 'e565218292@autonoma.edu.pe', '910225815', 'C. de Toño Puerta 548', 'activo', '2019-08-09', 'pregrado', 42, 2),
('e149591168', 'Urbano', 'Lucas Rovira', '57557852', 'DNI', '1985-04-14', 'F', 'urbano.lucas852@mail.com', 'e149591168@autonoma.edu.pe', '998760142', 'Acceso de Modesta Puga 408', 'activo', '2017-03-03', 'posgrado', 42, 2),
('e799800164', 'Ana', 'Menendez Revilla', '94845712', 'DNI', '1993-03-10', 'F', 'ana.menendez712@mail.com', 'e799800164@autonoma.edu.pe', '924716578', 'Callejón María Carmen Aguilar 535', 'suspendido', '2021-01-15', 'posgrado', 56, 2),
('e311058430', 'Rómulo', 'Barco Rosales', '72666364', 'DNI', '1994-11-27', 'F', 'rómulo.barco364@mail.com', 'e311058430@autonoma.edu.pe', '976021164', 'Cuesta de Calista Tovar 899', 'activo', '2020-09-10', 'pregrado', 22, 2),
('e556335118', 'Flor', 'Rueda Iglesias', '40538765', 'DNI', '1992-07-12', 'M', 'flor.rueda765@mail.com', 'e556335118@autonoma.edu.pe', '926481211', 'Pasaje de Montserrat Alberola 426', 'retirado', '2019-02-18', 'posgrado', 22, 2),
('e274734885', 'Heriberto', 'Martorell Núñez', '79790280', 'DNI', '2002-04-23', 'M', 'heriberto.martorell280@mail.com', 'e274734885@autonoma.edu.pe', '984123705', 'Callejón de Che Planas 595', 'suspendido', '2023-06-12', 'pregrado', 62, 2),
('e690906157', 'Nazaret', 'Tejada Izquierdo', '66156876', 'DNI', '1995-05-26', 'M', 'nazaret.tejada876@mail.com', 'e690906157@autonoma.edu.pe', '932484599', 'Vial Alicia Andreu 914', 'inactivo', '2017-10-02', 'pregrado', 32, 2),
('e663779122', 'Virgilio', 'Tenorio Quirós', '87054444', 'DNI', '1996-08-07', 'M', 'virgilio.tenorio444@mail.com', 'e663779122@autonoma.edu.pe', '933859719', 'Alameda de Roberta Galindo 625', 'inactivo', '2019-03-29', 'posgrado', 12, 2),
('e326619609', 'Anastasio', 'Somoza Galindo', '82071726', 'DNI', '1995-05-15', 'F', 'anastasio.somoza726@mail.com', 'e326619609@autonoma.edu.pe', '959407275', 'Callejón Julio Tomé 944', 'suspendido', '2021-12-25', 'pregrado', 37, 2),
('e258131898', 'Jose Miguel', 'Nadal Abril', '73389211', 'DNI', '1986-09-18', 'F', 'jose miguel.nadal211@mail.com', 'e258131898@autonoma.edu.pe', '937021352', 'Calle de Abel Uriarte 966', 'graduado', '2020-02-08', 'pregrado', 62, 2),
('e423988003', 'Dulce', 'Aguiló Rivas', '65698487', 'DNI', '1990-05-08', 'M', 'dulce.aguiló487@mail.com', 'e423988003@autonoma.edu.pe', '995905666', 'C. de Jacobo Sans 697', 'retirado', '2024-02-28', 'pregrado', 42, 2),
('e428685637', 'Marisela', 'Niño Agustín', '16444984', 'DNI', '2006-04-11', 'F', 'marisela.niño984@mail.com', 'e428685637@autonoma.edu.pe', '969090696', 'Callejón Gonzalo Fortuny 488', 'inactivo', '2022-12-28', 'pregrado', 80, 2),
('e922006301', 'Chema', 'Prado Paniagua', '37319453', 'DNI', '2005-05-12', 'M', 'chema.prado453@mail.com', 'e922006301@autonoma.edu.pe', '996818628', 'Via Anacleto Sala 759', 'graduado', '2015-12-08', 'pregrado', 80, 2),
('e162598919', 'Marcelino', 'Garcés Garcés', '95759517', 'DNI', '2006-02-06', 'M', 'marcelino.garcés517@mail.com', 'e162598919@autonoma.edu.pe', '903249518', 'Via de Agustina Bru 253', 'suspendido', '2016-11-15', 'pregrado', 66, 2),
('e206095376', 'Florinda', 'Carnero Garcés', '22285872', 'DNI', '1995-07-19', 'M', 'florinda.carnero872@mail.com', 'e206095376@autonoma.edu.pe', '984782348', 'Urbanización Ariadna Lledó 392', 'suspendido', '2018-08-09', 'posgrado', 49, 2),
('e666299818', 'Yésica', 'Carpio Arteaga', '42011325', 'DNI', '1988-02-23', 'M', 'yésica.carpio325@mail.com', 'e666299818@autonoma.edu.pe', '968408762', 'Alameda de Pilar Plaza 851', 'retirado', '2024-05-13', 'posgrado', 64, 2),
('e152452267', 'Juanito', 'Puga Tena', '69104983', 'DNI', '1990-02-22', 'F', 'juanito.puga983@mail.com', 'e152452267@autonoma.edu.pe', '935366378', 'Cañada Estela Ramirez 410', 'graduado', '2015-12-10', 'posgrado', 27, 2),
('e582654459', 'Amelia', 'Sevillano Ribera', '19712267', 'DNI', '2003-09-04', 'M', 'amelia.sevillano267@mail.com', 'e582654459@autonoma.edu.pe', '962929808', 'Glorieta Berta Pedrero 851', 'retirado', '2025-07-30', 'pregrado', 80, 2),
('e993625077', 'Amelia', 'Miranda Roselló', '46687924', 'DNI', '1997-07-14', 'M', 'amelia.miranda924@mail.com', 'e993625077@autonoma.edu.pe', '977646012', 'Glorieta Primitivo Hernando 720', 'retirado', '2015-10-14', 'posgrado', 77, 2),
('e270661163', 'Efraín', 'Rocamora Lago', '61454100', 'DNI', '1997-10-24', 'F', 'efraín.rocamora100@mail.com', 'e270661163@autonoma.edu.pe', '906397889', 'Acceso de Débora Pozo 25', 'activo', '2019-06-21', 'pregrado', 80, 2),
('e205991954', 'Mauricio', 'Sevillano Salgado', '62250323', 'DNI', '2002-06-08', 'M', 'mauricio.sevillano323@mail.com', 'e205991954@autonoma.edu.pe', '942007122', 'Callejón Alexandra Luna 889', 'activo', '2021-07-17', 'pregrado', 66, 2),
('e719499573', 'Constanza', 'Ricart Benavides', '61625966', 'DNI', '2004-06-19', 'F', 'constanza.ricart966@mail.com', 'e719499573@autonoma.edu.pe', '928935369', 'Ronda de Feliciano Cantón 454', 'activo', '2024-07-07', 'pregrado', 37, 2),
('e454542720', 'Fito', 'Carlos Perales', '19381138', 'DNI', '1989-04-28', 'F', 'fito.carlos138@mail.com', 'e454542720@autonoma.edu.pe', '930974472', 'Plaza Ana Antúnez 23', 'inactivo', '2025-05-16', 'pregrado', 53, 2),
('e817780001', 'Maura', 'Lara Mur', '89075970', 'DNI', '1995-11-13', 'F', 'maura.lara970@mail.com', 'e817780001@autonoma.edu.pe', '971908889', 'Via de Salomé Peña 797', 'activo', '2019-09-11', 'pregrado', 17, 2),
('e283688091', 'Vicenta', 'Barreda Conesa', '59001583', 'DNI', '2004-01-05', 'M', 'vicenta.barreda583@mail.com', 'e283688091@autonoma.edu.pe', '938155049', 'Cañada de Adrián Lara 330', 'activo', '2019-09-22', 'pregrado', 59, 2),
('e510880216', 'Alondra', 'Ibañez Barranco', '63437241', 'DNI', '1998-01-29', 'M', 'alondra.ibañez241@mail.com', 'e510880216@autonoma.edu.pe', '935067809', 'C. Benito Núñez 615', 'activo', '2021-02-13', 'pregrado', 68, 2),
('e545388293', 'Abigaíl', 'Puig Cabezas', '61732687', 'DNI', '1986-06-05', 'F', 'abigaíl.puig687@mail.com', 'e545388293@autonoma.edu.pe', '929245518', 'Plaza Abilio Mulet 792', 'suspendido', '2020-11-23', 'posgrado', 27, 2),
('e316120701', 'Jovita', 'Cueto Solana', '67028456', 'DNI', '1989-05-29', 'M', 'jovita.cueto456@mail.com', 'e316120701@autonoma.edu.pe', '919317908', 'Camino de Anunciación Egea 821', 'activo', '2022-04-16', 'pregrado', 56, 2),
('e243228964', 'Pascual', 'Márquez Ropero', '86459601', 'DNI', '1987-09-18', 'F', 'pascual.márquez601@mail.com', 'e243228964@autonoma.edu.pe', '964403048', 'Callejón de Jimena Nieto 803', 'inactivo', '2021-06-04', 'posgrado', 76, 2),
('e114973553', 'Armida', 'Fonseca Verdú', '98821440', 'DNI', '1988-08-30', 'M', 'armida.fonseca440@mail.com', 'e114973553@autonoma.edu.pe', '969085786', 'Vial Mario Suárez 208', 'inactivo', '2018-01-04', 'posgrado', 80, 2),
('e436312435', 'Vilma', 'Borrás Ferrando', '52605909', 'DNI', '1999-06-18', 'F', 'vilma.borrás909@mail.com', 'e436312435@autonoma.edu.pe', '973009957', 'Acceso de Anabel Hierro 410', 'activo', '2015-10-09', 'pregrado', 56, 2),
('e552794015', 'Hugo', 'Barriga Palomar', '33158190', 'DNI', '1989-07-23', 'F', 'hugo.barriga190@mail.com', 'e552794015@autonoma.edu.pe', '969580170', 'Glorieta de Carolina Villa 241', 'retirado', '2017-05-25', 'pregrado', 47, 2),
('e700849180', 'Juan Manuel', 'Borja Mas', '11723786', 'DNI', '1986-03-12', 'F', 'juan manuel.borja786@mail.com', 'e700849180@autonoma.edu.pe', '961621383', 'Cañada de Ignacia Caro 526', 'graduado', '2022-01-29', 'pregrado', 22, 2),
('e330467512', 'Pía', 'Ortuño Hernández', '49240784', 'DNI', '2000-02-18', 'M', 'pía.ortuño784@mail.com', 'e330467512@autonoma.edu.pe', '924828611', 'Rambla de Nico Aguado 734', 'inactivo', '2017-02-20', 'posgrado', 80, 2),
('e857894292', 'Regina', 'Palma Mendizábal', '50383897', 'DNI', '1991-09-28', 'F', 'regina.palma897@mail.com', 'e857894292@autonoma.edu.pe', '952392325', 'Pasadizo de Marcelino Alberdi 417', 'suspendido', '2019-09-08', 'posgrado', 80, 2),
('e326213321', 'Chelo', 'Parejo Barrena', '24207041', 'DNI', '1987-10-31', 'M', 'chelo.parejo041@mail.com', 'e326213321@autonoma.edu.pe', '982520878', 'Avenida Marianela Losada 922', 'suspendido', '2022-09-01', 'pregrado', 32, 2),
('e697591186', 'Anselmo', 'Agudo Solé', '21862569', 'DNI', '1988-04-06', 'M', 'anselmo.agudo569@mail.com', 'e697591186@autonoma.edu.pe', '972723305', 'Alameda de Anastasia Peiró 104', 'retirado', '2023-05-21', 'pregrado', 12, 2),
('e668069454', 'Estela', 'Contreras Borja', '94942686', 'DNI', '1988-04-17', 'F', 'estela.contreras686@mail.com', 'e668069454@autonoma.edu.pe', '977357764', 'Avenida Amado López 329', 'inactivo', '2024-09-12', 'pregrado', 76, 2),
('e187143226', 'Alejandra', 'Roldán Hervia', '99517256', 'DNI', '2003-08-03', 'M', 'alejandra.roldán256@mail.com', 'e187143226@autonoma.edu.pe', '963596697', 'Via de Andrea Galán 346', 'graduado', '2016-08-10', 'pregrado', 27, 2),
('e662601899', 'Rosa', 'Alfonso Hurtado', '16047109', 'DNI', '1992-08-31', 'M', 'rosa.alfonso109@mail.com', 'e662601899@autonoma.edu.pe', '994475308', 'Cuesta Desiderio Redondo 411', 'graduado', '2020-03-13', 'posgrado', 79, 2),
('e491973697', 'Yésica', 'Galiano Vilar', '85821402', 'DNI', '2005-04-24', 'M', 'yésica.galiano402@mail.com', 'e491973697@autonoma.edu.pe', '950579199', 'Glorieta Albert Oliva 107', 'inactivo', '2018-12-10', 'posgrado', 2, 2),
('e226704908', 'Azeneth', 'Menendez Alberola', '14364940', 'DNI', '1984-09-18', 'M', 'azeneth.menendez940@mail.com', 'e226704908@autonoma.edu.pe', '950733058', 'Paseo de Joaquina Duarte 32', 'activo', '2023-04-16', 'pregrado', 7, 2),
('e285261894', 'Daniela', 'Nicolás Portero', '13165330', 'DNI', '2005-07-31', 'M', 'daniela.nicolás330@mail.com', 'e285261894@autonoma.edu.pe', '928660588', 'Glorieta Perla Mur 360', 'suspendido', '2024-07-13', 'posgrado', 66, 2),
('e343329946', 'Perlita', 'Jaume Benavente', '34284023', 'DNI', '2005-05-07', 'M', 'perlita.jaume023@mail.com', 'e343329946@autonoma.edu.pe', '966439912', 'Rambla Águeda Cruz 939', 'graduado', '2022-01-24', 'posgrado', 74, 2),
('e830895005', 'Reinaldo', 'Burgos Torralba', '92340823', 'DNI', '1993-11-26', 'F', 'reinaldo.burgos823@mail.com', 'e830895005@autonoma.edu.pe', '969752911', 'Rambla de Azucena Avilés 36', 'suspendido', '2021-04-09', 'posgrado', 80, 2),
('e348525369', 'Manuel', 'Vázquez Enríquez', '67768974', 'DNI', '2004-04-01', 'M', 'manuel.vázquez974@mail.com', 'e348525369@autonoma.edu.pe', '964456467', 'Cuesta de Casandra Alba 160', 'activo', '2020-01-28', 'posgrado', 66, 2),
('e800190110', 'Mohamed', 'Torre Puig', '70606870', 'DNI', '1992-09-26', 'F', 'mohamed.torre870@mail.com', 'e800190110@autonoma.edu.pe', '988161036', 'Glorieta Bernardino Fajardo 921', 'inactivo', '2019-05-07', 'pregrado', 27, 2),
('e744947820', 'Diego', 'Río Valentín', '93507870', 'DNI', '2001-05-02', 'M', 'diego.río870@mail.com', 'e744947820@autonoma.edu.pe', '901998390', 'Plaza de Ernesto Aramburu 809', 'suspendido', '2015-11-04', 'pregrado', 70, 2),
('e322223570', 'Chus', 'Canals Rincón', '23329887', 'DNI', '1992-03-02', 'F', 'chus.canals887@mail.com', 'e322223570@autonoma.edu.pe', '923830099', 'Alameda de Lourdes Garay 578', 'retirado', '2021-05-22', 'pregrado', 42, 2),
('e185127099', 'Hipólito', 'Bellido Duarte', '77815219', 'DNI', '1992-09-22', 'F', 'hipólito.bellido219@mail.com', 'e185127099@autonoma.edu.pe', '979947930', 'Callejón de Albert Casas 415', 'activo', '2024-05-25', 'pregrado', 53, 2),
('e353098000', 'Luis Ángel', 'Pedrero Jáuregui', '72627605', 'DNI', '1995-10-02', 'M', 'luis ángel.pedrero605@mail.com', 'e353098000@autonoma.edu.pe', '990186312', 'C. de Jose Luis Jaume 842', 'suspendido', '2020-07-10', 'pregrado', 7, 2),
('e609841918', 'Hector', 'Abril Adadia', '37296004', 'DNI', '1997-12-01', 'M', 'hector.abril004@mail.com', 'e609841918@autonoma.edu.pe', '987216824', 'Pasaje de Jose Bernal 573', 'retirado', '2022-06-01', 'pregrado', 37, 2),
('e966203952', 'Ignacio', 'Guardiola Abril', '90921609', 'DNI', '1996-07-20', 'M', 'ignacio.guardiola609@mail.com', 'e966203952@autonoma.edu.pe', '940415673', 'Vial Cebrián Galán 804', 'suspendido', '2018-10-13', 'pregrado', 53, 2),
('e963071598', 'Héctor', 'Pareja Villanueva', '35421002', 'DNI', '2005-07-05', 'F', 'héctor.pareja002@mail.com', 'e963071598@autonoma.edu.pe', '930447417', 'Pasaje de Ruperta Díez 489', 'activo', '2019-04-28', 'posgrado', 66, 2),
('e748837874', 'Gervasio', 'Mariño Tolosa', '32117570', 'DNI', '1984-10-20', 'M', 'gervasio.mariño570@mail.com', 'e748837874@autonoma.edu.pe', '989709044', 'Pasadizo de Natalio Mendoza 647', 'retirado', '2024-12-19', 'pregrado', 32, 2),
('e770522260', 'Adoración', 'Roma Posada', '38357391', 'DNI', '1991-07-16', 'F', 'adoración.roma391@mail.com', 'e770522260@autonoma.edu.pe', '998246090', 'Plaza Anita Solera 613', 'activo', '2025-04-24', 'pregrado', 79, 2),
('e217618675', 'José Antonio', 'Gómez Trillo', '93745447', 'DNI', '1986-06-04', 'F', 'josé antonio.gómez447@mail.com', 'e217618675@autonoma.edu.pe', '969005046', 'Urbanización Ambrosio Raya 454', 'activo', '2022-01-10', 'posgrado', 17, 2),
('e531258719', 'Teo', 'Velázquez Fuster', '11247787', 'DNI', '2002-09-04', 'M', 'teo.velázquez787@mail.com', 'e531258719@autonoma.edu.pe', '987189563', 'Pasaje Petrona Guillen 737', 'inactivo', '2021-11-05', 'posgrado', 22, 2),
('e399082320', 'Tito', 'Peralta Hervia', '52101119', 'DNI', '1999-05-11', 'M', 'tito.peralta119@mail.com', 'e399082320@autonoma.edu.pe', '993317469', 'Rambla Estrella Espinosa 989', 'suspendido', '2018-08-22', 'posgrado', 22, 2),
('e721883811', 'Luna', 'Sanmiguel Montserrat', '81670895', 'DNI', '1989-02-17', 'M', 'luna.sanmiguel895@mail.com', 'e721883811@autonoma.edu.pe', '965627500', 'Avenida Adriana Moreno 228', 'activo', '2024-12-14', 'pregrado', 62, 2),
('e386305035', 'Victorino', 'Cadenas Saura', '53188392', 'DNI', '1990-07-12', 'F', 'victorino.cadenas392@mail.com', 'e386305035@autonoma.edu.pe', '907202860', 'Pasadizo de Remedios Coloma 375', 'activo', '2016-05-27', 'posgrado', 2, 2),
('e733758807', 'Macaria', 'Martinez Rios', '11048660', 'DNI', '1987-05-08', 'M', 'macaria.martinez660@mail.com', 'e733758807@autonoma.edu.pe', '966169961', 'Alameda Juan Manuel Oller 703', 'suspendido', '2024-11-27', 'pregrado', 53, 2),
('e888943105', 'Agapito', 'Carrión Vega', '23647571', 'DNI', '1986-09-12', 'F', 'agapito.carrión571@mail.com', 'e888943105@autonoma.edu.pe', '926469871', 'Ronda de Amada Iñiguez 53', 'retirado', '2020-01-09', 'pregrado', 7, 2),
('e419940003', 'Prudencio', 'Villalonga Izaguirre', '18734272', 'DNI', '1996-09-29', 'F', 'prudencio.villalonga272@mail.com', 'e419940003@autonoma.edu.pe', '959865860', 'Cuesta de Eliana Español 218', 'retirado', '2025-02-21', 'pregrado', 78, 2),
('e184128499', 'Teófila', 'Pelayo Sastre', '36308740', 'DNI', '2007-06-14', 'M', 'teófila.pelayo740@mail.com', 'e184128499@autonoma.edu.pe', '907300842', 'Cañada de Valentina Pinto 717', 'activo', '2016-10-23', 'pregrado', 49, 2),
('e540744537', 'Anacleto', 'Pons Hernandez', '67045455', 'DNI', '2005-09-20', 'M', 'anacleto.pons455@mail.com', 'e540744537@autonoma.edu.pe', '981653634', 'Plaza Octavio Alemán 387', 'suspendido', '2022-07-02', 'pregrado', 49, 2),
('e131307614', 'Nerea', 'Yáñez Ávila', '81442177', 'DNI', '1993-10-23', 'M', 'nerea.yáñez177@mail.com', 'e131307614@autonoma.edu.pe', '956222334', 'Alameda Chus Borrell 294', 'suspendido', '2021-09-26', 'pregrado', 42, 2),
('e590685315', 'Plinio', 'Martinez Iniesta', '54453137', 'DNI', '1987-02-18', 'F', 'plinio.martinez137@mail.com', 'e590685315@autonoma.edu.pe', '945375497', 'Acceso de Albert Bonilla 106', 'retirado', '2024-06-21', 'pregrado', 74, 2),
('e133699791', 'Etelvina', 'Cánovas Sanchez', '65826526', 'DNI', '1989-04-19', 'F', 'etelvina.cánovas526@mail.com', 'e133699791@autonoma.edu.pe', '952897341', 'Paseo Socorro Múñiz 181', 'inactivo', '2017-09-14', 'posgrado', 77, 2),
('e947917275', 'Juan Carlos', 'Hurtado Malo', '29537474', 'DNI', '2000-11-21', 'M', 'juan carlos.hurtado474@mail.com', 'e947917275@autonoma.edu.pe', '979299600', 'C. Irma Mur 919', 'suspendido', '2022-03-27', 'pregrado', 70, 2),
('e913576928', 'Rocío', 'Asensio Andreu', '65358142', 'DNI', '1990-07-04', 'M', 'rocío.asensio142@mail.com', 'e913576928@autonoma.edu.pe', '955574908', 'Glorieta Tadeo Almeida 645', 'graduado', '2018-06-05', 'posgrado', 22, 2),
('e230461797', 'Trini', 'Amigó Riera', '64952255', 'DNI', '1993-02-06', 'M', 'trini.amigó255@mail.com', 'e230461797@autonoma.edu.pe', '998297211', 'Plaza Ainara Sebastián 420', 'inactivo', '2019-02-17', 'pregrado', 49, 2),
('e339428416', 'Eloísa', 'Díez Garcés', '63169298', 'DNI', '1999-01-08', 'M', 'eloísa.díez298@mail.com', 'e339428416@autonoma.edu.pe', '903455751', 'Pasadizo de Ulises Villanueva 960', 'inactivo', '2015-08-16', 'posgrado', 42, 2),
('e942530426', 'Jonatan', 'Menendez Arévalo', '86125728', 'DNI', '1994-11-25', 'M', 'jonatan.menendez728@mail.com', 'e942530426@autonoma.edu.pe', '988656511', 'C. de Yéssica Valenzuela 932', 'inactivo', '2016-03-02', 'pregrado', 64, 2),
('e837814365', 'Nazario', 'Alegre Rius', '40614907', 'DNI', '1996-12-08', 'F', 'nazario.alegre907@mail.com', 'e837814365@autonoma.edu.pe', '951023924', 'Ronda de Nico Bonilla 888', 'activo', '2024-07-11', 'posgrado', 7, 2),
('e760061657', 'Maite', 'Cuadrado Moles', '58502811', 'DNI', '1987-01-22', 'M', 'maite.cuadrado811@mail.com', 'e760061657@autonoma.edu.pe', '902269901', 'Pasaje Julio Baena 929', 'graduado', '2015-08-27', 'posgrado', 80, 2),
('e844144161', 'Concha', 'Mancebo Criado', '67558309', 'DNI', '1999-09-19', 'F', 'concha.mancebo309@mail.com', 'e844144161@autonoma.edu.pe', '916767594', 'C. de Jose Ignacio Naranjo 550', 'retirado', '2022-04-01', 'pregrado', 59, 2),
('e900037518', 'Nieves', 'Mayo Manrique', '55097187', 'DNI', '1993-05-18', 'M', 'nieves.mayo187@mail.com', 'e900037518@autonoma.edu.pe', '969016040', 'Vial de Hortensia Álvarez 223', 'graduado', '2022-07-08', 'posgrado', 53, 2),
('e548581746', 'Jeremías', 'Sarmiento Olivera', '10987210', 'DNI', '2004-05-19', 'F', 'jeremías.sarmiento210@mail.com', 'e548581746@autonoma.edu.pe', '954134227', 'Cañada Eric Nogueira 948', 'retirado', '2025-07-11', 'pregrado', 62, 2),
('e603645930', 'Herberto', 'Rodrigo Baró', '29419210', 'DNI', '1999-11-07', 'M', 'herberto.rodrigo210@mail.com', 'e603645930@autonoma.edu.pe', '932266254', 'Vial Adalberto Hernando 606', 'activo', '2017-03-15', 'pregrado', 78, 2),
('e596773777', 'Glauco', 'Marti Acero', '83105955', 'DNI', '1999-10-14', 'M', 'glauco.marti955@mail.com', 'e596773777@autonoma.edu.pe', '953039468', 'Rambla Galo Borja 609', 'activo', '2018-07-28', 'pregrado', 76, 2),
('e434140479', 'Selena', 'Flores Arribas', '20578238', 'DNI', '2003-08-29', 'F', 'selena.flores238@mail.com', 'e434140479@autonoma.edu.pe', '994649032', 'Acceso de Jose Antonio Benavent 239', 'graduado', '2018-12-17', 'pregrado', 2, 2),
('e227573681', 'Juan Luis', 'Piñeiro Gibert', '64866112', 'DNI', '1987-12-20', 'F', 'juan luis.piñeiro112@mail.com', 'e227573681@autonoma.edu.pe', '973990724', 'C. de Aitana Arribas 381', 'retirado', '2025-07-23', 'posgrado', 42, 2),
('e763134185', 'Flora', 'Riba Tamayo', '40670579', 'DNI', '2005-08-08', 'F', 'flora.riba579@mail.com', 'e763134185@autonoma.edu.pe', '918117195', 'Ronda Aureliano Cañas 567', 'suspendido', '2019-07-22', 'pregrado', 64, 2),
('e567094842', 'Celso', 'Aramburu Escobar', '84567530', 'DNI', '1992-10-28', 'M', 'celso.aramburu530@mail.com', 'e567094842@autonoma.edu.pe', '924893192', 'Alameda de Plácido Jerez 733', 'retirado', '2021-01-18', 'posgrado', 2, 2),
('e758923082', 'Bautista', 'Cuenca Morales', '26344990', 'DNI', '2004-01-23', 'M', 'bautista.cuenca990@mail.com', 'e758923082@autonoma.edu.pe', '915622829', 'Urbanización de Baudelio Amorós 920', 'suspendido', '2017-10-02', 'posgrado', 74, 2),
('e795557327', 'Victor', 'Valera Valle', '42992059', 'DNI', '1987-12-12', 'F', 'victor.valera059@mail.com', 'e795557327@autonoma.edu.pe', '945525007', 'Via de Geraldo Garrido 738', 'retirado', '2019-01-23', 'posgrado', 56, 2),
('e320166717', 'Concha', 'Vila Vera', '94422986', 'DNI', '1988-08-07', 'M', 'concha.vila986@mail.com', 'e320166717@autonoma.edu.pe', '907666141', 'Callejón Cirino Machado 275', 'inactivo', '2020-05-09', 'posgrado', 56, 2),
('e508652197', 'Aránzazu', 'Chaparro Julián', '13833124', 'DNI', '2000-06-19', 'F', 'aránzazu.chaparro124@mail.com', 'e508652197@autonoma.edu.pe', '913904380', 'Cuesta de Fernando Ropero 17', 'inactivo', '2022-05-11', 'posgrado', 12, 2),
('e958083490', 'Rosa', 'Nicolás Bilbao', '24246870', 'DNI', '1998-02-01', 'F', 'rosa.nicolás870@mail.com', 'e958083490@autonoma.edu.pe', '942782772', 'Urbanización de María Cristina Jurado 749', 'activo', '2021-02-03', 'posgrado', 17, 2),
('e240238160', 'Baudelio', 'Pallarès Cañellas', '13183835', 'DNI', '1996-05-02', 'F', 'baudelio.pallarès835@mail.com', 'e240238160@autonoma.edu.pe', '966695828', 'Calle Darío Vilanova 614', 'suspendido', '2024-01-05', 'posgrado', 12, 2),
('e844388811', 'Rosa María', 'Merino Granados', '87492726', 'DNI', '1994-12-08', 'M', 'rosa maría.merino726@mail.com', 'e844388811@autonoma.edu.pe', '904351515', 'Via Lina Esparza 882', 'retirado', '2022-08-21', 'pregrado', 70, 2),
('e171435720', 'Benigno', 'Bejarano Benet', '79970923', 'DNI', '2001-03-11', 'M', 'benigno.bejarano923@mail.com', 'e171435720@autonoma.edu.pe', '941951345', 'Acceso Severo Fuente 462', 'graduado', '2020-06-19', 'posgrado', 62, 2),
('e837846410', 'Guillermo', 'Valbuena Peralta', '59511876', 'DNI', '1986-02-19', 'F', 'guillermo.valbuena876@mail.com', 'e837846410@autonoma.edu.pe', '997821365', 'Rambla de Gustavo Vilar 591', 'retirado', '2021-12-30', 'posgrado', 70, 2),
('e389080918', 'Celestina', 'Benavent Carmona', '77521425', 'DNI', '2007-04-04', 'M', 'celestina.benavent425@mail.com', 'e389080918@autonoma.edu.pe', '968031254', 'Vial de Marisa Campoy 346', 'retirado', '2022-01-31', 'posgrado', 77, 2),
('e136141376', 'Edelmiro', 'Tello Pera', '98419688', 'DNI', '2006-08-11', 'M', 'edelmiro.tello688@mail.com', 'e136141376@autonoma.edu.pe', '936272277', 'Cañada Ángeles Vaquero 762', 'retirado', '2019-05-01', 'posgrado', 70, 2),
('e877335257', 'Sarita', 'Tello Bru', '56294863', 'DNI', '2007-07-28', 'M', 'sarita.tello863@mail.com', 'e877335257@autonoma.edu.pe', '953642051', 'Vial de Francisco Tamayo 816', 'suspendido', '2017-04-29', 'posgrado', 2, 2),
('e354024130', 'Isa', 'Cabanillas Aragonés', '54126377', 'DNI', '1986-05-22', 'M', 'isa.cabanillas377@mail.com', 'e354024130@autonoma.edu.pe', '925559564', 'Via Isaura Vidal 605', 'suspendido', '2021-07-31', 'posgrado', 68, 2),
('e900564217', 'Rodolfo', 'Mariño Infante', '84989714', 'DNI', '1987-08-22', 'M', 'rodolfo.mariño714@mail.com', 'e900564217@autonoma.edu.pe', '957030473', 'Avenida de Martina Becerra 800', 'activo', '2019-01-16', 'pregrado', 70, 2),
('e913304169', 'Felipa', 'Gutierrez Francisco', '78781179', 'DNI', '1990-11-27', 'F', 'felipa.gutierrez179@mail.com', 'e913304169@autonoma.edu.pe', '949219340', 'Acceso de Teobaldo Zamora 661', 'suspendido', '2018-02-23', 'pregrado', 77, 2),
('e733222939', 'Régulo', 'Aguirre Murillo', '54503740', 'DNI', '1992-01-01', 'F', 'régulo.aguirre740@mail.com', 'e733222939@autonoma.edu.pe', '924959216', 'Glorieta de Máximo Peñalver 387', 'suspendido', '2020-04-12', 'pregrado', 7, 2),
('e610768151', 'Severo', 'Ibañez Cifuentes', '72246783', 'DNI', '1999-11-08', 'F', 'severo.ibañez783@mail.com', 'e610768151@autonoma.edu.pe', '931174226', 'Paseo de Andrés Felipe Baquero 307', 'graduado', '2020-12-06', 'posgrado', 66, 2),
('e657324601', 'David', 'Vélez Soriano', '96029620', 'DNI', '1997-09-08', 'M', 'david.vélez620@mail.com', 'e657324601@autonoma.edu.pe', '928770736', 'Urbanización Beatriz Ricart 723', 'suspendido', '2017-07-15', 'pregrado', 68, 2),
('e103306152', 'Joaquín', 'Infante Herranz', '66183541', 'DNI', '1987-02-20', 'F', 'joaquín.infante541@mail.com', 'e103306152@autonoma.edu.pe', '994133229', 'Avenida Juanita Escrivá 566', 'inactivo', '2016-12-22', 'posgrado', 66, 2),
('e470197419', 'Rosario', 'Hervás Figuerola', '28252622', 'DNI', '2000-09-29', 'M', 'rosario.hervás622@mail.com', 'e470197419@autonoma.edu.pe', '921354485', 'Pasadizo Buenaventura Montes 280', 'retirado', '2022-05-08', 'pregrado', 12, 2),
('e142225625', 'Alejo', 'Gabaldón Ortega', '75724631', 'DNI', '2007-07-18', 'M', 'alejo.gabaldón631@mail.com', 'e142225625@autonoma.edu.pe', '942382683', 'Pasaje Blas Folch 993', 'graduado', '2020-04-07', 'pregrado', 17, 2),
('e795534688', 'Fito', 'Arce Cañete', '76598147', 'DNI', '1988-12-21', 'M', 'fito.arce147@mail.com', 'e795534688@autonoma.edu.pe', '975775783', 'Rambla de Francisco Otero 433', 'retirado', '2018-02-24', 'posgrado', 27, 2),
('e940756007', 'Anna', 'Murcia Peñalver', '15926621', 'DNI', '1991-06-02', 'F', 'anna.murcia621@mail.com', 'e940756007@autonoma.edu.pe', '955406176', 'Camino de Adora Uribe 939', 'activo', '2018-05-20', 'posgrado', 78, 2),
('e806177630', 'Miriam', 'Cobos Alvarado', '44790221', 'DNI', '1989-12-07', 'F', 'miriam.cobos221@mail.com', 'e806177630@autonoma.edu.pe', '919940603', 'Plaza Enrique Martin 109', 'suspendido', '2024-11-27', 'posgrado', 76, 2),
('e645430891', 'Carmen', 'Calderón Aguiló', '42073879', 'DNI', '1997-06-19', 'F', 'carmen.calderón879@mail.com', 'e645430891@autonoma.edu.pe', '902203667', 'Calle Cesar Castro 49', 'retirado', '2019-08-19', 'pregrado', 80, 2),
('e247705416', 'Macario', 'Vilaplana Carbonell', '24332581', 'DNI', '2003-07-20', 'F', 'macario.vilaplana581@mail.com', 'e247705416@autonoma.edu.pe', '916246066', 'Ronda Basilio Pallarès 450', 'inactivo', '2023-03-07', 'posgrado', 77, 2),
('e851325069', 'Maura', 'Zorrilla Nicolás', '90367007', 'DNI', '1990-08-06', 'M', 'maura.zorrilla007@mail.com', 'e851325069@autonoma.edu.pe', '942234124', 'Avenida de Simón Barrera 965', 'suspendido', '2023-09-01', 'posgrado', 80, 2),
('e451793367', 'Olivia', 'Aroca Villa', '26454923', 'DNI', '1999-07-25', 'M', 'olivia.aroca923@mail.com', 'e451793367@autonoma.edu.pe', '983102800', 'Plaza Melania Francisco 209', 'inactivo', '2023-09-16', 'pregrado', 68, 2),
('e342246411', 'Heliodoro', 'Peña Verdú', '89978455', 'DNI', '1991-05-04', 'F', 'heliodoro.peña455@mail.com', 'e342246411@autonoma.edu.pe', '938800753', 'Callejón Lorenzo Escrivá 564', 'inactivo', '2022-09-12', 'posgrado', 77, 2),
('e379102444', 'Charo', 'Vergara Gaya', '66025295', 'DNI', '2005-12-14', 'M', 'charo.vergara295@mail.com', 'e379102444@autonoma.edu.pe', '936666923', 'Ronda de Haydée Peña 533', 'inactivo', '2021-09-12', 'posgrado', 77, 2),
('e196061245', 'Cecilia', 'Uría Zamorano', '47293627', 'DNI', '1987-09-19', 'M', 'cecilia.uría627@mail.com', 'e196061245@autonoma.edu.pe', '945523469', 'Cuesta de Flora Cerezo 889', 'inactivo', '2016-01-16', 'pregrado', 78, 2),
('e179367329', 'Olalla', 'Pintor Seguí', '56993079', 'DNI', '1986-03-21', 'F', 'olalla.pintor079@mail.com', 'e179367329@autonoma.edu.pe', '993162136', 'Via de Pilar Quevedo 795', 'suspendido', '2022-06-28', 'posgrado', 62, 2),
('e321192663', 'Dolores', 'Perera Reyes', '71916760', 'DNI', '1984-08-24', 'F', 'dolores.perera760@mail.com', 'e321192663@autonoma.edu.pe', '931290587', 'Pasaje de Teo Batlle 224', 'retirado', '2017-05-22', 'posgrado', 59, 2),
('e263786949', 'Abraham', 'Riera Ramón', '48859959', 'DNI', '1990-03-01', 'M', 'abraham.riera959@mail.com', 'e263786949@autonoma.edu.pe', '978112982', 'Cuesta de Alicia Mariscal 425', 'inactivo', '2017-11-03', 'posgrado', 59, 2),
('e886518254', 'Bernardino', 'Colom Escolano', '11551033', 'DNI', '1999-08-31', 'F', 'bernardino.colom033@mail.com', 'e886518254@autonoma.edu.pe', '901177509', 'Camino Anabel Casado 832', 'activo', '2016-07-12', 'posgrado', 12, 2),
('e997937504', 'Clemente', 'Melero Perez', '86429183', 'DNI', '1992-04-29', 'F', 'clemente.melero183@mail.com', 'e997937504@autonoma.edu.pe', '954778214', 'Alameda Gertrudis Blanch 860', 'activo', '2019-01-17', 'pregrado', 53, 2),
('e518006874', 'René', 'Villegas Cobos', '54850743', 'DNI', '2006-12-23', 'M', 'rené.villegas743@mail.com', 'e518006874@autonoma.edu.pe', '942247856', 'Plaza de Porfirio Aguilar 574', 'inactivo', '2017-10-22', 'posgrado', 37, 2),
('e258178582', 'Ale', 'Ricart Peiró', '53372693', 'DNI', '1992-04-15', 'M', 'ale.ricart693@mail.com', 'e258178582@autonoma.edu.pe', '955911255', 'Avenida Carmelita Grau 574', 'suspendido', '2024-10-12', 'posgrado', 32, 2),
('e286018140', 'Clímaco', 'Morell Arana', '26448531', 'DNI', '1991-04-29', 'F', 'clímaco.morell531@mail.com', 'e286018140@autonoma.edu.pe', '943047254', 'Paseo Eva María Uría 29', 'graduado', '2017-11-05', 'posgrado', 76, 2),
('e697652631', 'Timoteo', 'Chico Pastor', '66811631', 'DNI', '1989-01-30', 'F', 'timoteo.chico631@mail.com', 'e697652631@autonoma.edu.pe', '983919133', 'Camino Cándido Barriga 347', 'retirado', '2016-11-28', 'posgrado', 74, 2),
('e457641907', 'Adelia', 'Montalbán Talavera', '35093819', 'DNI', '1994-09-28', 'F', 'adelia.montalbán819@mail.com', 'e457641907@autonoma.edu.pe', '987394867', 'Pasaje Almudena Malo 784', 'activo', '2019-07-01', 'pregrado', 53, 2),
('e986804910', 'Nazaret', 'Blázquez Tovar', '74642354', 'DNI', '1994-07-19', 'F', 'nazaret.blázquez354@mail.com', 'e986804910@autonoma.edu.pe', '967412201', 'Pasaje Palmira Lorenzo 566', 'suspendido', '2023-06-05', 'posgrado', 32, 2),
('e452259064', 'Arturo', 'Páez Rosado', '28039077', 'DNI', '1999-11-07', 'M', 'arturo.páez077@mail.com', 'e452259064@autonoma.edu.pe', '963505432', 'Via Irene Cid 49', 'graduado', '2018-04-16', 'pregrado', 12, 2),
('e963384780', 'Hugo', 'Salvà Cantón', '65597440', 'DNI', '1989-12-31', 'M', 'hugo.salvà440@mail.com', 'e963384780@autonoma.edu.pe', '926063125', 'Avenida de Nicolasa Herranz 747', 'suspendido', '2017-10-27', 'pregrado', 59, 2),
('e169342120', 'Manu', 'Román Montes', '78466577', 'DNI', '1996-12-28', 'F', 'manu.román577@mail.com', 'e169342120@autonoma.edu.pe', '978398389', 'Alameda de Feliciana Noguera 236', 'suspendido', '2018-12-03', 'posgrado', 78, 2),
('e686728673', 'Cruz', 'Garmendia Pablo', '77062173', 'DNI', '1992-08-19', 'M', 'cruz.garmendia173@mail.com', 'e686728673@autonoma.edu.pe', '921778857', 'Cuesta de Serafina Valera 628', 'suspendido', '2022-07-26', 'pregrado', 27, 2),
('e941255257', 'Regina', 'Castejón Campo', '37159808', 'DNI', '1995-10-09', 'F', 'regina.castejón808@mail.com', 'e941255257@autonoma.edu.pe', '924978496', 'Camino de Camila Reina 535', 'retirado', '2019-02-24', 'pregrado', 62, 2),
('e339028122', 'Pepe', 'Alvarez Ortega', '77846425', 'DNI', '2006-06-28', 'F', 'pepe.alvarez425@mail.com', 'e339028122@autonoma.edu.pe', '932536561', 'Cuesta de Victorino Pont 979', 'retirado', '2022-09-10', 'posgrado', 64, 2),
('e536738018', 'Luisa', 'Almeida Araujo', '95221092', 'DNI', '1995-07-10', 'M', 'luisa.almeida092@mail.com', 'e536738018@autonoma.edu.pe', '940384277', 'Vial de Narciso Blázquez 934', 'inactivo', '2022-07-09', 'pregrado', 59, 2),
('e269011939', 'Amalia', 'Alberdi Barragán', '92142787', 'DNI', '2004-02-28', 'M', 'amalia.alberdi787@mail.com', 'e269011939@autonoma.edu.pe', '933270427', 'Alameda de María Cisneros 74', 'inactivo', '2021-06-08', 'posgrado', 66, 2),
('e489533711', 'Íñigo', 'Tello Palma', '20171326', 'DNI', '1990-11-02', 'M', 'íñigo.tello326@mail.com', 'e489533711@autonoma.edu.pe', '974476695', 'Pasaje Leonor Vall 612', 'retirado', '2019-05-13', 'posgrado', 53, 2),
('e632116752', 'Lina', 'Ángel Rocamora', '41191895', 'DNI', '1990-02-15', 'F', 'lina.ángel895@mail.com', 'e632116752@autonoma.edu.pe', '986789205', 'Via de Cleto Torrecilla 36', 'retirado', '2016-02-15', 'pregrado', 47, 2),
('e142186950', 'Noelia', 'Clemente Torrent', '73025680', 'DNI', '1997-01-01', 'F', 'noelia.clemente680@mail.com', 'e142186950@autonoma.edu.pe', '928716751', 'Rambla Cirino Feliu 102', 'activo', '2023-12-22', 'posgrado', 62, 2),
('e634625473', 'Reyna', 'Blasco Méndez', '46754095', 'DNI', '1992-05-01', 'M', 'reyna.blasco095@mail.com', 'e634625473@autonoma.edu.pe', '988929506', 'Plaza de Gregorio Pardo 101', 'inactivo', '2023-06-22', 'posgrado', 78, 2),
('e197224220', 'Fidela', 'Cañete Zorrilla', '13603452', 'DNI', '1994-11-05', 'F', 'fidela.cañete452@mail.com', 'e197224220@autonoma.edu.pe', '980773672', 'Cuesta Cándida Oliver 955', 'activo', '2024-09-13', 'posgrado', 70, 2),
('e545767652', 'Celso', 'Carretero Manjón', '19748731', 'DNI', '1990-02-01', 'M', 'celso.carretero731@mail.com', 'e545767652@autonoma.edu.pe', '996663551', 'Pasaje Teófilo Casal 76', 'graduado', '2025-01-05', 'pregrado', 27, 2),
('e710624549', 'Vicenta', 'Ferrán Criado', '61326168', 'DNI', '1991-09-08', 'M', 'vicenta.ferrán168@mail.com', 'e710624549@autonoma.edu.pe', '972032663', 'Paseo de Celso Alberto 844', 'graduado', '2016-05-25', 'pregrado', 74, 2),
('e162331113', 'Filomena', 'Jaén Chaves', '46591593', 'DNI', '2000-02-20', 'M', 'filomena.jaén593@mail.com', 'e162331113@autonoma.edu.pe', '933462170', 'Avenida Vera Jove 567', 'activo', '2019-08-05', 'posgrado', 80, 2),
('e230522571', 'María Jesús', 'Salmerón Corbacho', '61219173', 'DNI', '1988-05-25', 'M', 'maría jesús.salmerón173@mail.com', 'e230522571@autonoma.edu.pe', '984635864', 'Paseo Obdulia Cabeza 58', 'inactivo', '2016-11-13', 'posgrado', 56, 2),
('e206992421', 'Efraín', 'Rebollo Vega', '71406409', 'DNI', '1986-01-30', 'F', 'efraín.rebollo409@mail.com', 'e206992421@autonoma.edu.pe', '962054597', 'Pasadizo Ainara Villa 707', 'retirado', '2020-04-10', 'posgrado', 77, 2),
('e981850312', 'María Del Carmen', 'Serra Marí', '34234094', 'DNI', '2003-03-19', 'F', 'maría del carmen.serra094@mail.com', 'e981850312@autonoma.edu.pe', '908060522', 'Cuesta de Margarita Vaquero 884', 'retirado', '2023-01-31', 'posgrado', 7, 2),
('e972222168', 'Marcio', 'Vendrell Román', '80708165', 'DNI', '1988-08-18', 'F', 'marcio.vendrell165@mail.com', 'e972222168@autonoma.edu.pe', '933635877', 'Avenida de Agustina Girón 390', 'activo', '2017-01-16', 'posgrado', 59, 2),
('e403578942', 'Ester', 'Francisco Puerta', '82809482', 'DNI', '1990-09-19', 'F', 'ester.francisco482@mail.com', 'e403578942@autonoma.edu.pe', '930942935', 'Avenida de Felisa Olivares 602', 'activo', '2022-07-06', 'pregrado', 37, 2),
('e115911753', 'María Pilar', 'Pardo Arias', '51781086', 'DNI', '2005-01-24', 'M', 'maría pilar.pardo086@mail.com', 'e115911753@autonoma.edu.pe', '996317982', 'Cuesta de Georgina Vera 301', 'retirado', '2023-02-27', 'posgrado', 70, 2),
('e251170270', 'Julio', 'Alvarez Vicente', '83056164', 'DNI', '1995-08-14', 'M', 'julio.alvarez164@mail.com', 'e251170270@autonoma.edu.pe', '989008642', 'C. de Jorge Martin 888', 'inactivo', '2025-07-28', 'pregrado', 7, 2),
('e198947297', 'Piedad', 'Vara Soto', '72138473', 'DNI', '1985-09-09', 'M', 'piedad.vara473@mail.com', 'e198947297@autonoma.edu.pe', '973656238', 'Calle Imelda Sebastián 316', 'graduado', '2017-03-20', 'posgrado', 68, 2),
('e293761405', 'Remedios', 'Caparrós Iglesias', '14948090', 'DNI', '1999-05-31', 'F', 'remedios.caparrós090@mail.com', 'e293761405@autonoma.edu.pe', '974803536', 'Cuesta de Ciro Vargas 230', 'retirado', '2022-06-12', 'pregrado', 12, 2),
('e757728161', 'Candelario', 'Pomares Vicente', '30344684', 'DNI', '2006-01-25', 'F', 'candelario.pomares684@mail.com', 'e757728161@autonoma.edu.pe', '990201038', 'Glorieta de Carina Lobo 946', 'graduado', '2018-05-19', 'posgrado', 62, 2),
('e816241744', 'Pánfilo', 'Luque Pla', '95947787', 'DNI', '1986-11-11', 'F', 'pánfilo.luque787@mail.com', 'e816241744@autonoma.edu.pe', '926186117', 'Avenida Aristides Gálvez 269', 'suspendido', '2018-11-09', 'pregrado', 49, 2),
('e776733128', 'Flavio', 'Sanz Torrens', '44354070', 'DNI', '1984-11-05', 'M', 'flavio.sanz070@mail.com', 'e776733128@autonoma.edu.pe', '933462286', 'Pasadizo de Angelita Aller 426', 'retirado', '2019-06-11', 'pregrado', 78, 2),
('e221284910', 'Albina', 'Zurita Cabeza', '31977925', 'DNI', '1990-12-21', 'F', 'albina.zurita925@mail.com', 'e221284910@autonoma.edu.pe', '942613943', 'Avenida de Belén Pagès 347', 'suspendido', '2018-03-09', 'pregrado', 49, 2),
('e310190875', 'Ildefonso', 'Anaya Herrera', '65244859', 'DNI', '2002-07-08', 'F', 'ildefonso.anaya859@mail.com', 'e310190875@autonoma.edu.pe', '905282208', 'Camino Azucena Sáez 485', 'retirado', '2017-06-15', 'posgrado', 64, 2),
('e568202412', 'Berto', 'Catalá Palacio', '60681689', 'DNI', '1995-05-14', 'M', 'berto.catalá689@mail.com', 'e568202412@autonoma.edu.pe', '966979987', 'Vial Edu Grau 963', 'suspendido', '2023-12-09', 'pregrado', 7, 2),
('e826898767', 'Ruth', 'Bilbao Maza', '54670498', 'DNI', '2003-01-20', 'M', 'ruth.bilbao498@mail.com', 'e826898767@autonoma.edu.pe', '917285147', 'Vial Bernardo Sandoval 506', 'retirado', '2017-02-21', 'posgrado', 7, 2),
('e802727194', 'Víctor', 'Arteaga Huerta', '67506995', 'DNI', '2003-08-23', 'F', 'víctor.arteaga995@mail.com', 'e802727194@autonoma.edu.pe', '913262764', 'Cuesta Primitivo Alsina 434', 'inactivo', '2024-06-20', 'posgrado', 47, 2),
('e861889658', 'Aitor', 'Marco Colom', '53945305', 'DNI', '2002-07-31', 'F', 'aitor.marco305@mail.com', 'e861889658@autonoma.edu.pe', '987405542', 'Urbanización Wilfredo Perales 499', 'activo', '2022-08-05', 'posgrado', 27, 2),
('e560610874', 'Marciano', 'Angulo Carrión', '53058298', 'DNI', '1994-03-29', 'M', 'marciano.angulo298@mail.com', 'e560610874@autonoma.edu.pe', '947246043', 'Calle Anselma Pedrero 89', 'inactivo', '2024-09-07', 'pregrado', 53, 2),
('e894249557', 'Merche', 'Ávila Mena', '87380721', 'DNI', '1991-12-18', 'M', 'merche.ávila721@mail.com', 'e894249557@autonoma.edu.pe', '994798804', 'Plaza de Martina Fábregas 535', 'inactivo', '2023-09-27', 'posgrado', 56, 2),
('e681657965', 'Genoveva', 'Tena Ojeda', '88755189', 'DNI', '1985-02-20', 'M', 'genoveva.tena189@mail.com', 'e681657965@autonoma.edu.pe', '993033991', 'Vial de Luisina Ros 834', 'inactivo', '2015-11-19', 'pregrado', 7, 2),
('e578683901', 'Olga', 'Hoz Sainz', '18300642', 'DNI', '1990-08-23', 'F', 'olga.hoz642@mail.com', 'e578683901@autonoma.edu.pe', '971947416', 'Alameda Marina Mate 956', 'suspendido', '2023-11-20', 'pregrado', 59, 2),
('e232871395', 'Pacífica', 'Lobo Ariño', '33482832', 'DNI', '2001-05-27', 'M', 'pacífica.lobo832@mail.com', 'e232871395@autonoma.edu.pe', '905489670', 'C. de Guiomar Soriano 567', 'retirado', '2021-12-18', 'pregrado', 76, 2),
('e271829768', 'Macario', 'Cabrero González', '64813024', 'DNI', '1985-01-14', 'F', 'macario.cabrero024@mail.com', 'e271829768@autonoma.edu.pe', '983918409', 'Via Luisina Garay 306', 'retirado', '2024-03-11', 'pregrado', 53, 2),
('e538486756', 'Arcelia', 'Vilar Ordóñez', '10889597', 'DNI', '1985-01-21', 'F', 'arcelia.vilar597@mail.com', 'e538486756@autonoma.edu.pe', '983856972', 'Plaza de Desiderio Zabaleta 580', 'inactivo', '2024-10-05', 'pregrado', 32, 2),
('e653664665', 'Martirio', 'Rosales Barral', '53763161', 'DNI', '2004-08-23', 'M', 'martirio.rosales161@mail.com', 'e653664665@autonoma.edu.pe', '977291026', 'Camino de Rosa Burgos 635', 'graduado', '2023-10-28', 'posgrado', 76, 2),
('e299062819', 'Rosenda', 'Pereira Borrego', '48174939', 'DNI', '1990-04-10', 'F', 'rosenda.pereira939@mail.com', 'e299062819@autonoma.edu.pe', '904994316', 'Urbanización de Armida Seco 409', 'graduado', '2021-09-16', 'pregrado', 47, 2),
('e195920862', 'Fabiana', 'Martin Agudo', '22851236', 'DNI', '1993-03-01', 'F', 'fabiana.martin236@mail.com', 'e195920862@autonoma.edu.pe', '960291992', 'Pasaje Laura Tamarit 97', 'activo', '2017-06-20', 'pregrado', 68, 2),
('e580589622', 'María Luisa', 'Reguera Cabrero', '99801379', 'DNI', '2003-07-11', 'F', 'maría luisa.reguera379@mail.com', 'e580589622@autonoma.edu.pe', '907249224', 'Vial de Angelita Corominas 477', 'activo', '2016-08-05', 'pregrado', 42, 2),
('e425406769', 'Wálter', 'Carbajo Juliá', '85746563', 'DNI', '2000-02-12', 'M', 'wálter.carbajo563@mail.com', 'e425406769@autonoma.edu.pe', '982039169', 'Glorieta Rosendo Batlle 569', 'retirado', '2023-02-25', 'posgrado', 74, 2),
('e571935275', 'Manuela', 'Téllez Crespo', '32712927', 'DNI', '2006-11-03', 'M', 'manuela.téllez927@mail.com', 'e571935275@autonoma.edu.pe', '970960987', 'Ronda Poncio Torrijos 600', 'graduado', '2017-08-09', 'pregrado', 53, 2),
('e898059747', 'Gaspar', 'Olivé Barranco', '54455881', 'DNI', '2003-02-16', 'F', 'gaspar.olivé881@mail.com', 'e898059747@autonoma.edu.pe', '918763556', 'Vial de Carolina Casado 463', 'inactivo', '2020-12-22', 'pregrado', 56, 2),
('e196015612', 'Gerardo', 'Bernad Fábregas', '73943513', 'DNI', '2004-02-02', 'M', 'gerardo.bernad513@mail.com', 'e196015612@autonoma.edu.pe', '922440428', 'Glorieta Leopoldo Vargas 889', 'inactivo', '2018-12-30', 'pregrado', 7, 2),
('e140570402', 'Jose Francisco', 'Calvo Mateos', '30905396', 'DNI', '1989-06-27', 'F', 'jose francisco.calvo396@mail.com', 'e140570402@autonoma.edu.pe', '968212384', 'Paseo de Filomena Morales 433', 'inactivo', '2022-07-19', 'pregrado', 64, 2),
('e209313909', 'Nilda', 'Ros Villa', '48074881', 'DNI', '2002-03-09', 'F', 'nilda.ros881@mail.com', 'e209313909@autonoma.edu.pe', '968610238', 'Plaza Florina Becerra 27', 'inactivo', '2019-01-11', 'posgrado', 53, 2),
('e285640194', 'Albert', 'Bejarano Roman', '97775628', 'DNI', '1990-08-15', 'M', 'albert.bejarano628@mail.com', 'e285640194@autonoma.edu.pe', '980562342', 'C. de Sarita Palomar 191', 'activo', '2025-06-04', 'posgrado', 22, 2),
('e639020083', 'Hernando', 'Llorente Font', '62121506', 'DNI', '1992-06-30', 'F', 'hernando.llorente506@mail.com', 'e639020083@autonoma.edu.pe', '948824427', 'Cuesta Lucas Mateu 276', 'inactivo', '2018-03-05', 'posgrado', 79, 2),
('e269968918', 'Ariadna', 'Cifuentes Bernat', '62426844', 'DNI', '1986-04-19', 'F', 'ariadna.cifuentes844@mail.com', 'e269968918@autonoma.edu.pe', '917701991', 'Rambla Juan Luis Ramis 705', 'retirado', '2016-03-18', 'pregrado', 70, 2),
('e635689032', 'Luciano', 'Casals Castilla', '52151570', 'DNI', '2003-08-08', 'F', 'luciano.casals570@mail.com', 'e635689032@autonoma.edu.pe', '967499412', 'Cuesta de Fito Mendoza 906', 'graduado', '2020-05-24', 'posgrado', 62, 2),
('e409836224', 'Pedro', 'Elorza Balaguer', '63040734', 'DNI', '2003-06-19', 'M', 'pedro.elorza734@mail.com', 'e409836224@autonoma.edu.pe', '916059297', 'Rambla de Manuel Llobet 218', 'suspendido', '2023-04-07', 'posgrado', 17, 2),
('e379211859', 'Dan', 'Sales Lobato', '10698627', 'DNI', '1984-10-19', 'F', 'dan.sales627@mail.com', 'e379211859@autonoma.edu.pe', '900026053', 'Acceso de Goyo Pinilla 854', 'suspendido', '2024-06-12', 'posgrado', 49, 2),
('e192925417', 'Albino', 'Jordán Oller', '10794497', 'DNI', '1996-01-09', 'M', 'albino.jordán497@mail.com', 'e192925417@autonoma.edu.pe', '922508943', 'Vial Miriam Trujillo 758', 'graduado', '2023-08-09', 'pregrado', 80, 2),
('e699956473', 'Régulo', 'Perea Cazorla', '93714628', 'DNI', '1986-12-11', 'M', 'régulo.perea628@mail.com', 'e699956473@autonoma.edu.pe', '919636223', 'Alameda de Jorge Múñiz 496', 'inactivo', '2021-05-13', 'pregrado', 64, 2),
('e605379211', 'Camila', 'Gilabert Alcaraz', '24924895', 'DNI', '2005-02-09', 'M', 'camila.gilabert895@mail.com', 'e605379211@autonoma.edu.pe', '949312861', 'Acceso de Anastasio Arenas 264', 'graduado', '2016-08-15', 'posgrado', 42, 2),
('e495921497', 'Luciana', 'Jara Arrieta', '25787356', 'DNI', '2004-06-20', 'F', 'luciana.jara356@mail.com', 'e495921497@autonoma.edu.pe', '936366005', 'Cañada Emma Albero 486', 'activo', '2025-07-10', 'pregrado', 2, 2),
('e950322726', 'Leandra', 'Tenorio Olivera', '24265296', 'DNI', '1988-08-06', 'M', 'leandra.tenorio296@mail.com', 'e950322726@autonoma.edu.pe', '901929871', 'Calle de Coral Quiroga 375', 'inactivo', '2022-03-14', 'pregrado', 78, 2),
('e807884425', 'Beatriz', 'Ibarra Agudo', '21652571', 'DNI', '1993-07-09', 'M', 'beatriz.ibarra571@mail.com', 'e807884425@autonoma.edu.pe', '956832510', 'Alameda de Salud Roma 125', 'graduado', '2022-03-08', 'pregrado', 64, 2),
('e614708356', 'Eva', 'Corral Llobet', '63244433', 'DNI', '1990-07-15', 'F', 'eva.corral433@mail.com', 'e614708356@autonoma.edu.pe', '947382205', 'Acceso de Ernesto Carreño 442', 'suspendido', '2018-01-14', 'pregrado', 74, 2),
('e902192663', 'Macaria', 'Bermúdez Cuevas', '27130807', 'DNI', '1998-03-07', 'M', 'macaria.bermúdez807@mail.com', 'e902192663@autonoma.edu.pe', '968191801', 'Rambla Jonatan Martorell 584', 'graduado', '2015-11-16', 'posgrado', 79, 2),
('e880073061', 'Sigfrido', 'Alcalá Báez', '35974407', 'DNI', '1999-01-13', 'M', 'sigfrido.alcalá407@mail.com', 'e880073061@autonoma.edu.pe', '980756256', 'Pasadizo Leonardo Ávila 821', 'activo', '2025-06-09', 'pregrado', 12, 2),
('e305952091', 'Alexandra', 'Arjona Bermejo', '74423356', 'DNI', '1993-05-23', 'M', 'alexandra.arjona356@mail.com', 'e305952091@autonoma.edu.pe', '942549222', 'Cuesta Amancio Martorell 602', 'retirado', '2018-10-06', 'pregrado', 80, 2),
('e394914008', 'Paloma', 'Roldan Osorio', '45005585', 'DNI', '2005-11-25', 'F', 'paloma.roldan585@mail.com', 'e394914008@autonoma.edu.pe', '910323648', 'Cañada Erasmo Jara 486', 'retirado', '2018-09-17', 'pregrado', 64, 2),
('e385762759', 'José Ángel', 'Prats Villalba', '96445305', 'DNI', '2007-05-05', 'F', 'josé ángel.prats305@mail.com', 'e385762759@autonoma.edu.pe', '919394778', 'Camino de Cloe Canals 277', 'retirado', '2024-04-08', 'posgrado', 17, 2);


INSERT INTO PeriodoAcademico (nombre_periodo, fecha_inicio, fecha_fin, tipo_periodo, estado) VALUES
-- Año 2015
('2015-Verano', '2015-01-10', '2015-02-28', 'verano', 'cerrado'),
('2015-I', '2015-03-01', '2015-07-15', 'regular', 'cerrado'),
('2015-II', '2015-08-01', '2015-12-15', 'regular', 'cerrado'),

-- Año 2016
('2016-Verano', '2016-01-10', '2016-02-28', 'verano', 'cerrado'),
('2016-I', '2016-03-01', '2016-07-15', 'regular', 'cerrado'),
('2016-II', '2016-08-01', '2016-12-15', 'regular', 'cerrado'),

-- Año 2017
('2017-Verano', '2017-01-10', '2017-02-28', 'verano', 'cerrado'),
('2017-I', '2017-03-01', '2017-07-15', 'regular', 'cerrado'),
('2017-II', '2017-08-01', '2017-12-15', 'regular', 'cerrado'),

-- Año 2018
('2018-Verano', '2018-01-10', '2018-02-28', 'verano', 'cerrado'),
('2018-I', '2018-03-01', '2018-07-15', 'regular', 'cerrado'),
('2018-II', '2018-08-01', '2018-12-15', 'regular', 'cerrado'),

-- Año 2019
('2019-Verano', '2019-01-10', '2019-02-28', 'verano', 'cerrado'),
('2019-I', '2019-03-01', '2019-07-15', 'regular', 'cerrado'),
('2019-II', '2019-08-01', '2019-12-15', 'regular', 'cerrado'),

-- Año 2020
('2020-Verano', '2020-01-10', '2020-02-28', 'verano', 'cerrado'),
('2020-I', '2020-03-01', '2020-07-15', 'regular', 'cerrado'),
('2020-II', '2020-08-01', '2020-12-15', 'regular', 'cerrado'),

-- Año 2021
('2021-Verano', '2021-01-10', '2021-02-28', 'verano', 'cerrado'),
('2021-I', '2021-03-01', '2021-07-15', 'regular', 'cerrado'),
('2021-II', '2021-08-01', '2021-12-15', 'regular', 'cerrado'),

-- Año 2022
('2022-Verano', '2022-01-10', '2022-02-28', 'verano', 'cerrado'),
('2022-I', '2022-03-01', '2022-07-15', 'regular', 'cerrado'),
('2022-II', '2022-08-01', '2022-12-15', 'regular', 'cerrado'),

-- Año 2023
('2023-Verano', '2023-01-10', '2023-02-28', 'verano', 'cerrado'),
('2023-I', '2023-03-01', '2023-07-15', 'regular', 'cerrado'),
('2023-II', '2023-08-01', '2023-12-15', 'regular', 'cerrado'),

-- Año 2024
('2024-Verano', '2024-01-10', '2024-02-28', 'verano', 'cerrado'),
('2024-I', '2024-03-01', '2024-07-15', 'regular', 'cerrado'),
('2024-II', '2024-08-01', '2024-12-15', 'regular', 'cerrado'),

-- Año 2025
('2025-Verano', '2025-01-10', '2025-02-28', 'verano', 'activo'),
('2025-I', '2025-03-01', '2025-07-15', 'regular', 'activo'),
('2025-II', '2025-08-01', '2025-12-15', 'regular', 'programado');


INSERT INTO Curso (codigo_curso, nombre_curso, creditos, horas_teoricas, horas_practicas, semestre_sugerido, estado, id_departamento) VALUES
-- Programación (id_departamento: 4)
('PROG101', 'Programación Básica', 3, 2, 2, 1, 'activo', 4),
('PROG102', 'Algoritmos y Estructuras de Datos', 4, 3, 2, 2, 'activo', 4),
('PROG201', 'Programación Orientada a Objetos', 4, 3, 2, 3, 'activo', 4),
('PROG301', 'Desarrollo Web', 3, 2, 2, 4, 'activo', 4),
('PROG401', 'Bases de Datos', 4, 3, 2, 5, 'activo', 4),

-- Redes (id_departamento: 5)
('RED101', 'Fundamentos de Redes', 3, 2, 2, 2, 'activo', 5),
('RED201', 'Redes Avanzadas', 4, 3, 2, 4, 'activo', 5),
('RED301', 'Seguridad en Redes', 3, 2, 2, 5, 'activo', 5),
('RED302', 'Administración de Servidores', 4, 3, 2, 6, 'activo', 5),
('RED401', 'Comunicaciones Inalámbricas', 3, 2, 2, 7, 'activo', 5),

-- Inteligencia Artificial (id_departamento: 6)
('IA101', 'Introducción a la Inteligencia Artificial', 3, 2, 2, 4, 'activo', 6),
('IA201', 'Aprendizaje Automático', 4, 3, 2, 5, 'activo', 6),
('IA301', 'Redes Neuronales', 4, 3, 2, 6, 'activo', 6),
('IA302', 'Procesamiento de Lenguaje Natural', 3, 2, 2, 7, 'activo', 6),
('IA401', 'Visión por Computadora', 4, 3, 2, 8, 'activo', 6),

-- Estructuras (id_departamento: 1)
('ESTR101', 'Mecánica de Materiales', 4, 3, 2, 3, 'activo', 1),
('ESTR201', 'Análisis Estructural', 4, 3, 2, 4, 'activo', 1),
('ESTR301', 'Diseño de Estructuras de Concreto', 4, 3, 2, 6, 'activo', 1),
('ESTR302', 'Diseño de Estructuras Metálicas', 4, 3, 2, 7, 'activo', 1),
('ESTR401', 'Dinámica Estructural', 4, 3, 2, 8, 'activo', 1),

-- Hidráulica (id_departamento: 2)
('HID101', 'Hidráulica Básica', 3, 2, 2, 3, 'activo', 2),
('HID201', 'Mecánica de Fluidos', 4, 3, 2, 4, 'activo', 2),
('HID301', 'Hidráulica Avanzada', 4, 3, 2, 6, 'activo', 2),
('HID302', 'Diseño de Sistemas de Riego', 3, 2, 2, 7, 'activo', 2),
('HID401', 'Hidrología Aplicada', 4, 3, 2, 8, 'activo', 2),

-- Geotecnia (id_departamento: 3)
('GEO101', 'Mecánica de Suelos', 4, 3, 2, 3, 'activo', 3),
('GEO201', 'Cimentaciones', 4, 3, 2, 4, 'activo', 3),
('GEO301', 'Estabilidad de Taludes', 3, 2, 2, 6, 'activo', 3),
('GEO302', 'Geotecnia Ambiental', 3, 2, 2, 7, 'activo', 3),
('GEO401', 'Ingeniería de Rocas', 4, 3, 2, 8, 'activo', 3),

-- Termodinámica (id_departamento: 7)
('TERM101', 'Fundamentos de Termodinámica', 4, 3, 2, 3, 'activo', 7),
('TERM201', 'Termodinámica Aplicada', 4, 3, 2, 4, 'activo', 7),
('TERM301', 'Transferencia de Calor', 4, 3, 2, 6, 'activo', 7),
('TERM302', 'Máquinas Térmicas', 3, 2, 2, 7, 'activo', 7),
('TERM401', 'Energías Renovables Térmicas', 3, 2, 2, 8, 'activo', 7),

-- Diseño Mecánico (id_departamento: 8)
('DISM101', 'Dibujo Técnico', 3, 2, 2, 1, 'activo', 8),
('DISM201', 'Diseño Mecánico I', 4, 3, 2, 4, 'activo', 8),
('DISM301', 'Diseño Mecánico II', 4, 3, 2, 6, 'activo', 8),
('DISM302', 'Elementos de Máquinas', 4, 3, 2, 7, 'activo', 8),
('DISM401', 'Diseño de Sistemas Mecánicos', 4, 3, 2, 8, 'activo', 8),

-- Materiales (id_departamento: 9)
('MAT101', 'Ciencia de Materiales', 3, 2, 2, 3, 'activo', 9),
('MAT201', 'Ensayos de Materiales', 4, 3, 2, 4, 'activo', 9),
('MAT301', 'Metalurgia', 4, 3, 2, 6, 'activo', 9),
('MAT302', 'Polímeros y Compuestos', 3, 2, 2, 7, 'activo', 9),
('MAT401', 'Nanomateriales', 4, 3, 2, 8, 'activo', 9);



INSERT INTO Curso (codigo_curso, nombre_curso, creditos, horas_teoricas, horas_practicas, semestre_sugerido, estado, id_departamento) VALUES
-- Diseño Arquitectónico (id_departamento: 10)
('ARQ101', 'Fundamentos de Diseño Arquitectónico', 3, 2, 2, 1, 'activo', 10),
('ARQ201', 'Diseño de Viviendas', 4, 3, 2, 3, 'activo', 10),
('ARQ301', 'Diseño de Espacios Públicos', 4, 3, 2, 5, 'activo', 10),
('ARQ302', 'Arquitectura Sostenible', 3, 2, 2, 7, 'activo', 10),
('ARQ401', 'Proyecto Arquitectónico Final', 5, 3, 4, 10, 'activo', 10),

-- Urbanismo (id_departamento: 11)
('URB101', 'Introducción al Urbanismo', 3, 2, 2, 2, 'activo', 11),
('URB201', 'Planificación Urbana', 4, 3, 2, 4, 'activo', 11),
('URB301', 'Diseño de Espacios Urbanos', 4, 3, 2, 6, 'activo', 11),
('URB302', 'Movilidad y Transporte Urbano', 3, 2, 2, 7, 'activo', 11),
('URB401', 'Desarrollo Sostenible en Ciudades', 4, 3, 2, 8, 'activo', 11),

-- Historia del Arte (id_departamento: 12)
('ARTH101', 'Historia del Arte I', 3, 2, 2, 1, 'activo', 12),
('ARTH201', 'Historia del Arte II', 3, 2, 2, 3, 'activo', 12),
('ARTH301', 'Arte Contemporáneo', 3, 2, 2, 5, 'activo', 12),
('ARTH302', 'Arte Latinoamericano', 3, 2, 2, 7, 'activo', 12),
('ARTH401', 'Teoría del Arte', 4, 3, 2, 9, 'activo', 12),

-- Cirugía (id_departamento: 13)
('CIR101', 'Fundamentos de Cirugía', 4, 3, 2, 4, 'activo', 13),
('CIR201', 'Técnicas Quirúrgicas', 4, 2, 4, 5, 'activo', 13),
('CIR301', 'Cirugía General', 5, 3, 4, 7, 'activo', 13),
('CIR302', 'Cirugía de Urgencia', 4, 2, 4, 8, 'activo', 13),
('CIR401', 'Cirugía Especializada', 5, 3, 4, 10, 'activo', 13),

-- Medicina Interna (id_departamento: 14)
('MEDI101', 'Fundamentos de Medicina Interna', 4, 3, 2, 4, 'activo', 14),
('MEDI201', 'Diagnóstico Clínico', 4, 3, 2, 5, 'activo', 14),
('MEDI301', 'Medicina Interna I', 5, 3, 4, 6, 'activo', 14),
('MEDI302', 'Medicina Interna II', 5, 3, 4, 8, 'activo', 14),
('MEDI401', 'Casos Clínicos Complejos', 5, 2, 6, 10, 'activo', 14),

-- Pediatría (id_departamento: 15)
('PED101', 'Fundamentos de Pediatría', 4, 3, 2, 4, 'activo', 15),
('PED201', 'Pediatría General', 4, 3, 2, 5, 'activo', 15),
('PED301', 'Neonatología', 4, 2, 4, 6, 'activo', 15),
('PED302', 'Pediatría de Urgencia', 4, 2, 4, 8, 'activo', 15),
('PED401', 'Pediatría Especializada', 5, 3, 4, 10, 'activo', 15),

-- Derecho Penal (id_departamento: 16)
('PEN101', 'Introducción al Derecho Penal', 3, 2, 2, 1, 'activo', 16),
('PEN201', 'Derecho Penal I', 4, 3, 2, 4, 'activo', 16),
('PEN301', 'Derecho Penal II', 4, 3, 2, 6, 'activo', 16),
('PEN302', 'Criminología', 3, 2, 2, 7, 'activo', 16),
('PEN401', 'Casos Prácticos de Derecho Penal', 4, 3, 2, 8, 'activo', 16),

-- Derecho Civil (id_departamento: 17)
('CIV101', 'Introducción al Derecho Civil', 3, 2, 2, 1, 'activo', 17),
('CIV201', 'Derecho Civil I', 4, 3, 2, 3, 'activo', 17),
('CIV301', 'Derecho Civil II', 4, 3, 2, 5, 'activo', 17),
('CIV302', 'Contratos y Obligaciones', 3, 2, 2, 6, 'activo', 17),
('CIV401', 'Derecho de Familia', 3, 2, 2, 7, 'activo', 17),

-- Derecho Constitucional (id_departamento: 18)
('CONST101', 'Introducción al Derecho Constitucional', 3, 2, 2, 1, 'activo', 18),
('CONST201', 'Derecho Constitucional I', 4, 3, 2, 3, 'activo', 18),
('CONST301', 'Derecho Constitucional II', 4, 3, 2, 5, 'activo', 18),
('CONST302', 'Derechos Humanos', 3, 2, 2, 6, 'activo', 18),
('CONST401', 'Análisis Constitucional Comparado', 4, 3, 2, 8, 'activo', 18),

-- Economía (id_departamento: 19)
('ECO101', 'Introducción a la Economía', 3, 2, 2, 1, 'activo', 19),
('ECO201', 'Microeconomía', 4, 3, 2, 3, 'activo', 19),
('ECO301', 'Macroeconomía', 4, 3, 2, 5, 'activo', 19),
('ECO302', 'Economía Internacional', 4, 3, 2, 7, 'activo', 19),
('ECO401', 'Política Económica', 4, 3, 2, 8, 'activo', 19),

-- Finanzas (id_departamento: 20)
('FIN101', 'Fundamentos de Finanzas', 3, 2, 2, 2, 'activo', 20),
('FIN201', 'Gestión Financiera', 4, 3, 2, 4, 'activo', 20),
('FIN301', 'Análisis de Inversiones', 4, 3, 2, 6, 'activo', 20),
('FIN302', 'Finanzas Corporativas', 4, 3, 2, 7, 'activo', 20),
('FIN401', 'Mercados Financieros', 4, 3, 2, 8, 'activo', 20),

-- Contabilidad (id_departamento: 21)
('CONT101', 'Contabilidad General', 3, 2, 2, 1, 'activo', 21),
('CONT201', 'Contabilidad Financiera', 4, 3, 2, 3, 'activo', 21),
('CONT301', 'Contabilidad de Costos', 4, 3, 2, 5, 'activo', 21),
('CONT302', 'Auditoría', 4, 3, 2, 7, 'activo', 21),
('CONT401', 'Normas Internacionales de Contabilidad', 4, 3, 2, 8, 'activo', 21),

-- Psicología (id_departamento: 22)
('PSI101', 'Introducción a la Psicología', 3, 2, 2, 1, 'activo', 22),
('PSI201', 'Psicología del Desarrollo', 4, 3, 2, 3, 'activo', 22),
('PSI301', 'Psicología Clínica', 4, 3, 2, 5, 'activo', 22),
('PSI302', 'Psicología Social', 3, 2, 2, 6, 'activo', 22),
('PSI401', 'Psicología Organizacional', 4, 3, 2, 8, 'activo', 22),

-- Sociología (id_departamento: 23)
('SOC101', 'Introducción a la Sociología', 3, 2, 2, 1, 'activo', 23),
('SOC201', 'Sociología Urbana', 4, 3, 2, 3, 'activo', 23),
('SOC301', 'Sociología Rural', 4, 3, 2, 5, 'activo', 23),
('SOC302', 'Teorías Sociológicas', 4, 3, 2, 7, 'activo', 23),
('SOC401', 'Metodología de la Investigación Social', 4, 3, 2, 8, 'activo', 23),

-- Trabajo Social (id_departamento: 24)
('TSOC101', 'Fundamentos de Trabajo Social', 3, 2, 2, 1, 'activo', 24),
('TSOC201', 'Intervención Social Comunitaria', 4, 3, 2, 3, 'activo', 24),
('TSOC301', 'Políticas Públicas y Trabajo Social', 4, 3, 2, 5, 'activo', 24),
('TSOC302', 'Trabajo Social en Crisis', 3, 2, 2, 7, 'activo', 24),
('TSOC401', 'Proyectos Sociales', 4, 3, 2, 8, 'activo', 24),

-- Pedagogía (id_departamento: 25)
('PEDA101', 'Fundamentos de Pedagogía', 3, 2, 2, 1, 'activo', 25),
('PEDA201', 'Psicopedagogía', 4, 3, 2, 3, 'activo', 25),
('PEDA301', 'Didáctica General', 4, 3, 2, 5, 'activo', 25),
('PEDA302', 'Evaluación Educativa', 3, 2, 2, 7, 'activo', 25),
('PEDA401', 'Innovación Educativa', 4, 3, 2, 8, 'activo', 25),

-- Didáctica (id_departamento: 26)
('DID101', 'Fundamentos de Didáctica', 3, 2, 2, 1, 'activo', 26),
('DID201', 'Didáctica de la Matemática', 4, 3, 2, 3, 'activo', 26),
('DID301', 'Didáctica de las Ciencias', 4, 3, 2, 5, 'activo', 26),
('DID302', 'Didáctica de la Lengua', 3, 2, 2, 7, 'activo', 26),
('DID401', 'Tecnología Educativa', 4, 3, 2, 8, 'activo', 26),

-- Orientación Educativa (id_departamento: 27)
('ORIE101', 'Introducción a la Orientación Educativa', 3, 2, 2, 1, 'activo', 27),
('ORIE201', 'Consejería Académica', 4, 3, 2, 3, 'activo', 27),
('ORIE301', 'Técnicas de Orientación Vocacional', 4, 3, 2, 5, 'activo', 27),
('ORIE302', 'Orientación Psicológica en Escuelas', 3, 2, 2, 7, 'activo', 27),
('ORIE401', 'Gestión de la Orientación Educativa', 4, 3, 2, 8, 'activo', 27),

-- Pintura (id_departamento: 28)
('PINT101', 'Fundamentos de Pintura', 3, 2, 2, 1, 'activo', 28),
('PINT201', 'Técnicas Pictóricas', 4, 2, 4, 3, 'activo', 28),
('PINT301', 'Pintura al Óleo', 4, 2, 4, 5, 'activo', 28),
('PINT302', 'Pintura Acrílica', 3, 2, 2, 7, 'activo', 28),
('PINT401', 'Proyecto de Pintura Final', 5, 2, 6, 9, 'activo', 28),

-- Música (id_departamento: 29)
('MUS101', 'Fundamentos de Música', 3, 2, 2, 1, 'activo', 29),
('MUS201', 'Teoría Musical', 4, 3, 2, 3, 'activo', 29),
('MUS301', 'Composición Musical', 4, 2, 4, 5, 'activo', 29),
('MUS302', 'Armonía y Contrapunto', 4, 3, 2, 7, 'activo', 29),
('MUS401', 'Producción Musical', 4, 2, 4, 9, 'activo', 29),

-- Diseño Gráfico (id_departamento: 30)
('DGRA101', 'Fundamentos de Diseño Gráfico', 3, 2, 2, 1, 'activo', 30),
('DGRA201', 'Tipografía y Composición', 4, 3, 2, 3, 'activo', 30),
('DGRA301', 'Diseño Digital', 4, 2, 4, 5, 'activo', 30),
('DGRA302', 'Diseño de Identidad Corporativa', 4, 3, 2, 7, 'activo', 30),
('DGRA401', 'Proyecto Final de Diseño Gráfico', 5, 2, 6, 9, 'activo', 30);


INSERT INTO Seccion (numero_seccion, cupo_maximo, cupo_actual, estado, id_curso, id_periodo, id_docente) VALUES
('A1', 34, 0, 'abierta', 1, 5, 42),
('B1', 31, 0, 'abierta', 1, 17, 96),
('A1', 38, 0, 'cerrada', 2, 23, 8),
('B1', 39, 0, 'abierta', 2, 30, 77),
('A1', 37, 0, 'abierta', 3, 8, 20),
('B1', 33, 0, 'cancelada', 3, 14, 62),
('A1', 40, 0, 'abierta', 4, 6, 13),
('B1', 34, 0, 'cerrada', 4, 28, 53),
('A1', 31, 0, 'abierta', 5, 9, 90),
('B1', 37, 0, 'abierta', 5, 20, 15),
('A1', 33, 0, 'abierta', 6, 15, 38),
('B1', 32, 0, 'cerrada', 6, 32, 55),
('A1', 35, 0, 'abierta', 7, 21, 48),
('B1', 38, 0, 'abierta', 7, 2, 24),
('A1', 40, 0, 'cancelada', 8, 1, 36),
('B1', 36, 0, 'abierta', 8, 18, 81),
('A1', 39, 0, 'cerrada', 9, 29, 9),
('B1', 38, 0, 'abierta', 9, 13, 64),
('A1', 31, 0, 'abierta', 10, 3, 70),
('B1', 36, 0, 'abierta', 10, 19, 11),
('A1', 34, 0, 'abierta', 11, 7, 89),
('B1', 33, 0, 'cerrada', 11, 27, 52),
('A1', 32, 0, 'abierta', 12, 25, 34),
('B1', 37, 0, 'abierta', 12, 16, 18),
('A1', 39, 0, 'abierta', 13, 2, 46),
('B1', 40, 0, 'cancelada', 13, 8, 83),
('A1', 35, 0, 'abierta', 14, 30, 6),
('B1', 34, 0, 'cerrada', 14, 21, 59),
('A1', 37, 0, 'abierta', 15, 11, 26),
('B1', 33, 0, 'abierta', 15, 5, 77),
('A1', 31, 0, 'abierta', 16, 13, 94),
('B1', 36, 0, 'cerrada', 16, 24, 19),
('A1', 39, 0, 'abierta', 17, 28, 3),
('B1', 40, 0, 'abierta', 17, 10, 81),
('A1', 34, 0, 'abierta', 18, 15, 38),
('B1', 32, 0, 'cancelada', 18, 7, 42),
('A1', 38, 0, 'cerrada', 19, 33, 57),
('B1', 35, 0, 'abierta', 19, 14, 96),
('A1', 37, 0, 'abierta', 20, 6, 12),
('B1', 31, 0, 'cerrada', 20, 2, 40),
('A1', 33, 0, 'abierta', 21, 18, 79),
('B1', 39, 0, 'abierta', 21, 20, 26),
('A1', 40, 0, 'cancelada', 22, 1, 63),
('B1', 35, 0, 'abierta', 22, 4, 25),
('A1', 38, 0, 'abierta', 23, 17, 44),
('B1', 37, 0, 'cerrada', 23, 9, 29),
('A1', 34, 0, 'abierta', 24, 5, 99),
('B1', 36, 0, 'abierta', 24, 31, 41),
('A1', 39, 0, 'abierta', 25, 12, 47),
('B1', 32, 0, 'cerrada', 25, 23, 4),
('A1', 33, 0, 'abierta', 26, 8, 55),
('B1', 37, 0, 'cerrada', 26, 15, 72),
('A1', 40, 0, 'abierta', 27, 12, 34),
('B1', 35, 0, 'abierta', 27, 27, 63),
('A1', 32, 0, 'cancelada', 28, 10, 41),
('B1', 38, 0, 'abierta', 28, 21, 11),
('A1', 36, 0, 'cerrada', 29, 18, 66),
('B1', 39, 0, 'abierta', 29, 6, 83),
('A1', 34, 0, 'abierta', 30, 2, 78),
('B1', 33, 0, 'abierta', 30, 19, 24),
('A1', 37, 0, 'cerrada', 31, 14, 92),
('B1', 31, 0, 'abierta', 31, 29, 46),
('A1', 38, 0, 'abierta', 32, 25, 20),
('B1', 36, 0, 'cancelada', 32, 4, 87),
('A1', 35, 0, 'cerrada', 33, 16, 59),
('B1', 39, 0, 'abierta', 33, 30, 18),
('A1', 40, 0, 'abierta', 34, 11, 71),
('B1', 38, 0, 'abierta', 34, 33, 9),
('A1', 34, 0, 'abierta', 35, 5, 99),
('B1', 37, 0, 'cerrada', 35, 7, 26),
('A1', 32, 0, 'abierta', 36, 22, 54),
('B1', 39, 0, 'abierta', 36, 3, 15),
('A1', 36, 0, 'cancelada', 37, 1, 42),
('B1', 31, 0, 'abierta', 37, 9, 80),
('A1', 33, 0, 'abierta', 38, 6, 17),
('B1', 40, 0, 'cerrada', 38, 26, 39),
('A1', 35, 0, 'abierta', 39, 13, 94),
('B1', 34, 0, 'abierta', 39, 20, 64),
('A1', 37, 0, 'cerrada', 40, 15, 77),
('B1', 39, 0, 'abierta', 40, 23, 33),
('A1', 32, 0, 'abierta', 41, 8, 5),
('B1', 36, 0, 'cancelada', 41, 28, 88),
('A1', 31, 0, 'abierta', 42, 17, 13),
('B1', 38, 0, 'abierta', 42, 2, 75),
('A1', 34, 0, 'cerrada', 43, 19, 40),
('B1', 35, 0, 'abierta', 43, 10, 53),
('A1', 39, 0, 'abierta', 44, 4, 68),
('B1', 33, 0, 'abierta', 44, 14, 30),
('A1', 37, 0, 'cancelada', 45, 21, 82),
('B1', 38, 0, 'cerrada', 45, 9, 95),
('A1', 40, 0, 'abierta', 46, 6, 7),
('B1', 32, 0, 'abierta', 46, 31, 50),
('A1', 36, 0, 'abierta', 51, 13, 82),
('B1', 31, 0, 'cerrada', 51, 9, 56),
('A1', 35, 0, 'abierta', 52, 28, 33),
('B1', 40, 0, 'abierta', 52, 5, 97),
('A1', 33, 0, 'abierta', 53, 6, 4),
('B1', 37, 0, 'cancelada', 53, 21, 64),
('A1', 34, 0, 'abierta', 54, 14, 73),
('B1', 39, 0, 'cerrada', 54, 19, 84),
('A1', 32, 0, 'abierta', 55, 11, 18),
('B1', 36, 0, 'abierta', 55, 26, 48),
('A1', 38, 0, 'cerrada', 56, 33, 90),
('B1', 31, 0, 'abierta', 56, 7, 25),
('A1', 39, 0, 'abierta', 57, 1, 55),
('B1', 33, 0, 'abierta', 57, 15, 39),
('A1', 35, 0, 'cancelada', 58, 2, 16),
('B1', 37, 0, 'cerrada', 58, 8, 43),
('A1', 40, 0, 'abierta', 59, 18, 14),
('B1', 34, 0, 'abierta', 59, 10, 77),
('A1', 33, 0, 'abierta', 60, 30, 71),
('B1', 38, 0, 'cerrada', 60, 25, 61),
('A1', 39, 0, 'abierta', 61, 12, 28),
('B1', 36, 0, 'abierta', 61, 3, 93),
('A1', 31, 0, 'cancelada', 62, 23, 99),
('B1', 35, 0, 'cerrada', 62, 17, 42),
('A1', 37, 0, 'abierta', 63, 29, 11),
('B1', 34, 0, 'abierta', 63, 4, 68),
('A1', 38, 0, 'abierta', 64, 8, 59),
('B1', 33, 0, 'cerrada', 64, 19, 13),
('A1', 36, 0, 'cancelada', 65, 14, 53),
('B1', 40, 0, 'abierta', 65, 22, 74),
('A1', 32, 0, 'abierta', 66, 1, 36),
('B1', 39, 0, 'cerrada', 66, 28, 88),
('A1', 34, 0, 'abierta', 67, 9, 27),
('B1', 37, 0, 'abierta', 67, 13, 21),
('A1', 31, 0, 'cerrada', 68, 16, 47),
('B1', 38, 0, 'abierta', 68, 24, 63),
('A1', 35, 0, 'cancelada', 69, 32, 15),
('B1', 36, 0, 'abierta', 69, 6, 8),
('A1', 39, 0, 'abierta', 70, 18, 35),
('B1', 34, 0, 'cerrada', 70, 5, 49),
('A1', 37, 0, 'abierta', 71, 3, 60),
('B1', 40, 0, 'abierta', 71, 12, 41),
('A1', 33, 0, 'abierta', 72, 11, 7),
('B1', 38, 0, 'cancelada', 72, 15, 32),
('A1', 36, 0, 'cerrada', 73, 4, 75),
('B1', 32, 0, 'abierta', 73, 20, 45),
('A1', 31, 0, 'abierta', 74, 27, 50),
('B1', 37, 0, 'abierta', 74, 2, 20),
('A1', 35, 0, 'cerrada', 75, 7, 19),
('B1', 39, 0, 'abierta', 75, 23, 54),
('A1', 33, 0, 'abierta', 76, 8, 28),
('B1', 36, 0, 'cerrada', 76, 31, 93),
('A1', 39, 0, 'abierta', 77, 3, 62),
('B1', 32, 0, 'abierta', 77, 22, 19),
('A1', 34, 0, 'cancelada', 78, 19, 77),
('B1', 37, 0, 'abierta', 78, 25, 54),
('A1', 38, 0, 'cerrada', 79, 10, 31),
('B1', 33, 0, 'abierta', 79, 6, 47),
('A1', 36, 0, 'abierta', 80, 28, 15),
('B1', 35, 0, 'abierta', 80, 1, 41),
('A1', 31, 0, 'cerrada', 81, 30, 68),
('B1', 39, 0, 'abierta', 81, 12, 88),
('A1', 33, 0, 'abierta', 82, 16, 36),
('B1', 38, 0, 'cancelada', 82, 7, 59),
('A1', 40, 0, 'abierta', 83, 9, 20),
('B1', 32, 0, 'cerrada', 83, 5, 64),
('A1', 35, 0, 'abierta', 84, 18, 91),
('B1', 37, 0, 'abierta', 84, 24, 56),
('A1', 34, 0, 'abierta', 85, 2, 26),
('B1', 36, 0, 'cerrada', 85, 29, 38),
('A1', 39, 0, 'abierta', 86, 13, 95),
('B1', 33, 0, 'abierta', 86, 23, 48),
('A1', 37, 0, 'cancelada', 87, 21, 11),
('B1', 40, 0, 'abierta', 87, 4, 65),
('A1', 36, 0, 'cerrada', 88, 27, 72),
('B1', 32, 0, 'abierta', 88, 11, 50),
('A1', 31, 0, 'abierta', 89, 20, 85),
('B1', 35, 0, 'abierta', 89, 14, 33),
('A1', 38, 0, 'cerrada', 90, 17, 73),
('B1', 33, 0, 'abierta', 90, 26, 9),
('A1', 39, 0, 'abierta', 91, 6, 17),
('B1', 31, 0, 'cancelada', 91, 8, 99),
('A1', 37, 0, 'abierta', 92, 15, 46),
('B1', 36, 0, 'cerrada', 92, 3, 14),
('A1', 34, 0, 'abierta', 93, 28, 81),
('B1', 40, 0, 'abierta', 93, 10, 37),
('A1', 35, 0, 'cerrada', 94, 1, 53),
('B1', 32, 0, 'abierta', 94, 22, 30),
('A1', 38, 0, 'abierta', 95, 19, 76),
('B1', 33, 0, 'abierta', 95, 13, 25),
('A1', 31, 0, 'cerrada', 96, 25, 84),
('B1', 39, 0, 'abierta', 96, 6, 42),
('A1', 36, 0, 'cancelada', 97, 29, 58),
('B1', 35, 0, 'abierta', 97, 12, 44),
('A1', 37, 0, 'abierta', 98, 4, 21),
('B1', 40, 0, 'cerrada', 98, 16, 7),
('A1', 33, 0, 'abierta', 99, 23, 66),
('B1', 38, 0, 'abierta', 99, 18, 13),
('A1', 34, 0, 'cerrada', 100, 2, 39),
('B1', 39, 0, 'abierta', 100, 15, 96);

INSERT INTO Horario (dia_semana, hora_inicio, hora_fin, tipo_actividad, id_seccion, id_aula) VALUES
('lunes', '08:00', '10:00', 'clase', 1, 233),
('miercoles', '10:00', '12:00', 'clase', 1, 187),
('viernes', '14:00', '16:00', 'laboratorio', 1, 362),

('martes', '08:00', '10:00', 'clase', 2, 198),
('jueves', '10:00', '12:00', 'clase', 2, 309),
('sabado', '14:00', '16:00', 'tutoria', 2, 275),

('lunes', '10:00', '12:00', 'clase', 3, 322),
('miercoles', '14:00', '16:00', 'clase', 3, 154),
('viernes', '08:00', '10:00', 'examen', 3, 393),

('martes', '14:00', '16:00', 'clase', 4, 276),
('jueves', '08:00', '10:00', 'clase', 4, 180),
('sabado', '10:00', '12:00', 'laboratorio', 4, 377),

('lunes', '08:00', '10:00', 'clase', 5, 194),
('miercoles', '10:00', '12:00', 'clase', 5, 351),
('viernes', '14:00', '16:00', 'tutoria', 5, 162),

('martes', '08:00', '10:00', 'clase', 6, 245),
('jueves', '10:00', '12:00', 'clase', 6, 212),
('sabado', '14:00', '16:00', 'examen', 6, 310),

('lunes', '10:00', '12:00', 'clase', 7, 358),
('miercoles', '14:00', '16:00', 'clase', 7, 184),
('viernes', '08:00', '10:00', 'laboratorio', 7, 221),

('martes', '14:00', '16:00', 'clase', 8, 332),
('jueves', '08:00', '10:00', 'clase', 8, 267),
('sabado', '10:00', '12:00', 'tutoria', 8, 388),

('lunes', '08:00', '10:00', 'clase', 9, 200),
('miercoles', '10:00', '12:00', 'clase', 9, 343),
('viernes', '14:00', '16:00', 'examen', 9, 170),

('martes', '08:00', '10:00', 'clase', 10, 295),
('jueves', '10:00', '12:00', 'clase', 10, 179),
('sabado', '14:00', '16:00', 'laboratorio', 10, 354),

-- ... continuar patrón hasta la sección 50 ...
('lunes', '08:00', '10:00', 'clase', 50, 228),
('miercoles', '10:00', '12:00', 'clase', 50, 187),
('viernes', '14:00', '16:00', 'tutoria', 50, 374),
('martes', '08:00', '10:00', 'clase', 51, 311),
('jueves', '10:00', '12:00', 'clase', 51, 227),
('sabado', '14:00', '16:00', 'laboratorio', 51, 395),

('lunes', '10:00', '12:00', 'clase', 52, 177),
('miercoles', '14:00', '16:00', 'clase', 52, 358),
('viernes', '08:00', '10:00', 'tutoria', 52, 246),

('martes', '14:00', '16:00', 'clase', 53, 367),
('jueves', '08:00', '10:00', 'clase', 53, 276),
('sabado', '10:00', '12:00', 'examen', 53, 191),

('lunes', '08:00', '10:00', 'clase', 54, 235),
('miercoles', '10:00', '12:00', 'clase', 54, 355),
('viernes', '14:00', '16:00', 'laboratorio', 54, 188),

('martes', '08:00', '10:00', 'clase', 55, 229),
('jueves', '10:00', '12:00', 'clase', 55, 179),
('sabado', '14:00', '16:00', 'tutoria', 55, 384),

('lunes', '10:00', '12:00', 'clase', 56, 399),
('miercoles', '14:00', '16:00', 'clase', 56, 182),
('viernes', '08:00', '10:00', 'examen', 56, 269),

('martes', '14:00', '16:00', 'clase', 57, 333),
('jueves', '08:00', '10:00', 'clase', 57, 275),
('sabado', '10:00', '12:00', 'laboratorio', 57, 165),

('lunes', '08:00', '10:00', 'clase', 58, 318),
('miercoles', '10:00', '12:00', 'clase', 58, 372),
('viernes', '14:00', '16:00', 'tutoria', 58, 212),

('martes', '08:00', '10:00', 'clase', 59, 268),
('jueves', '10:00', '12:00', 'clase', 59, 199),
('sabado', '14:00', '16:00', 'examen', 59, 393),

('lunes', '10:00', '12:00', 'clase', 60, 354),
('miercoles', '14:00', '16:00', 'clase', 60, 240),
('viernes', '08:00', '10:00', 'laboratorio', 60, 264),

-- ... continuar patrón ...
('lunes', '08:00', '10:00', 'clase', 100, 368),
('miercoles', '10:00', '12:00', 'clase', 100, 237),
('viernes', '14:00', '16:00', 'tutoria', 100, 159),
('martes', '08:00', '10:00', 'clase', 101, 212),
('jueves', '10:00', '12:00', 'clase', 101, 371),
('sabado', '14:00', '16:00', 'laboratorio', 101, 254),

('lunes', '10:00', '12:00', 'clase', 102, 355),
('miercoles', '14:00', '16:00', 'clase', 102, 161),
('viernes', '08:00', '10:00', 'tutoria', 102, 399),

('martes', '14:00', '16:00', 'clase', 103, 256),
('jueves', '08:00', '10:00', 'clase', 103, 193),
('sabado', '10:00', '12:00', 'examen', 103, 374),

('lunes', '08:00', '10:00', 'clase', 104, 232),
('miercoles', '10:00', '12:00', 'clase', 104, 357),
('viernes', '14:00', '16:00', 'laboratorio', 104, 181),

('martes', '08:00', '10:00', 'clase', 105, 281),
('jueves', '10:00', '12:00', 'clase', 105, 342),
('sabado', '14:00', '16:00', 'tutoria', 105, 192),

('lunes', '10:00', '12:00', 'clase', 106, 159),
('miercoles', '14:00', '16:00', 'clase', 106, 348),
('viernes', '08:00', '10:00', 'examen', 106, 236),

('martes', '14:00', '16:00', 'clase', 107, 399),
('jueves', '08:00', '10:00', 'clase', 107, 284),
('sabado', '10:00', '12:00', 'laboratorio', 107, 260),

('lunes', '08:00', '10:00', 'clase', 108, 329),
('miercoles', '10:00', '12:00', 'clase', 108, 198),
('viernes', '14:00', '16:00', 'tutoria', 108, 359),

('martes', '08:00', '10:00', 'clase', 109, 275),
('jueves', '10:00', '12:00', 'clase', 109, 355),
('sabado', '14:00', '16:00', 'examen', 109, 153),

('lunes', '10:00', '12:00', 'clase', 110, 190),
('miercoles', '14:00', '16:00', 'clase', 110, 367),
('viernes', '08:00', '10:00', 'laboratorio', 110, 312),

-- ... continuar patrón ...
('lunes', '08:00', '10:00', 'clase', 150, 245),
('miercoles', '10:00', '12:00', 'clase', 150, 153),
('viernes', '14:00', '16:00', 'tutoria', 150, 374);


INSERT INTO Matricula (fecha_matricula, estado, tipo_matricula, id_estudiante, id_periodo) VALUES
('2015-02-20', 'activa', 'primera vez', 1000, 1),
('2015-08-15', 'activa', 'renovacion', 1000, 2),
('2016-02-18', 'activa', 'renovacion', 1000, 3),
('2016-08-10', 'aplazada', 'reingreso', 1000, 5),

('2015-02-21', 'activa', 'primera vez', 1001, 1),
('2015-08-12', 'cancelada', 'renovacion', 1001, 2),
('2016-02-19', 'activa', 'renovacion', 1001, 3),
('2016-08-09', 'activa', 'renovacion', 1001, 4),
('2017-02-14', 'activa', 'renovacion', 1001, 5),

('2015-08-13', 'activa', 'primera vez', 1002, 2),
('2016-02-15', 'activa', 'renovacion', 1002, 3),
('2016-08-12', 'aplazada', 'renovacion', 1002, 4),
('2017-02-12', 'activa', 'reingreso', 1002, 5),

('2016-02-16', 'activa', 'primera vez', 1003, 3),
('2016-08-08', 'activa', 'renovacion', 1003, 4),
('2017-02-10', 'activa', 'renovacion', 1003, 5),

('2015-02-19', 'activa', 'primera vez', 1004, 1),
('2015-08-14', 'activa', 'renovacion', 1004, 2),
('2016-02-17', 'cancelada', 'renovacion', 1004, 3),
('2016-08-11', 'activa', 'renovacion', 1004, 4),
('2017-02-13', 'activa', 'reingreso', 1004, 6),

('2015-08-10', 'activa', 'primera vez', 1005, 2),
('2016-02-12', 'aplazada', 'renovacion', 1005, 3),
('2016-08-09', 'activa', 'renovacion', 1005, 4),
('2017-02-14', 'activa', 'renovacion', 1005, 5),

('2015-02-18', 'activa', 'primera vez', 1006, 1),
('2015-08-12', 'activa', 'renovacion', 1006, 2),
('2016-02-14', 'cancelada', 'renovacion', 1006, 3),
('2016-08-10', 'activa', 'renovacion', 1006, 4),

('2015-02-20', 'activa', 'primera vez', 1007, 1),
('2015-08-15', 'activa', 'renovacion', 1007, 2),
('2016-02-18', 'activa', 'renovacion', 1007, 3),
('2016-08-14', 'activa', 'renovacion', 1007, 4),
('2017-02-15', 'aplazada', 'reingreso', 1007, 6),

('2015-08-14', 'activa', 'primera vez', 1008, 2),
('2016-02-17', 'activa', 'renovacion', 1008, 3),
('2016-08-12', 'cancelada', 'renovacion', 1008, 4),
('2017-02-13', 'activa', 'renovacion', 1008, 5),

('2015-02-21', 'activa', 'primera vez', 1009, 1),
('2015-08-13', 'activa', 'renovacion', 1009, 2),
('2016-02-19', 'aplazada', 'renovacion', 1009, 3),
('2016-08-15', 'activa', 'renovacion', 1009, 4),
('2017-02-12', 'activa', 'renovacion', 1009, 6),

-- ... hasta el estudiante 1049 con 3-6 periodos cada uno ...
('2016-02-17', 'activa', 'primera vez', 1049, 3),
('2016-08-13', 'activa', 'renovacion', 1049, 4),
('2017-02-14', 'cancelada', 'renovacion', 1049, 5),
('2016-08-12', 'activa', 'primera vez', 1050, 4),
('2017-02-15', 'activa', 'renovacion', 1050, 5),
('2017-08-10', 'activa', 'renovacion', 1050, 6),

('2015-08-13', 'activa', 'primera vez', 1051, 2),
('2016-02-18', 'cancelada', 'renovacion', 1051, 3),
('2016-08-11', 'activa', 'renovacion', 1051, 4),
('2017-02-12', 'activa', 'renovacion', 1051, 5),
('2017-08-09', 'activa', 'reingreso', 1051, 6),

('2015-02-19', 'activa', 'primera vez', 1052, 1),
('2015-08-12', 'activa', 'renovacion', 1052, 2),
('2016-02-16', 'activa', 'renovacion', 1052, 3),

('2015-02-21', 'activa', 'primera vez', 1053, 1),
('2015-08-15', 'activa', 'renovacion', 1053, 2),
('2016-02-19', 'aplazada', 'renovacion', 1053, 3),
('2016-08-14', 'activa', 'renovacion', 1053, 4),

('2016-02-14', 'activa', 'primera vez', 1054, 3),
('2016-08-09', 'activa', 'renovacion', 1054, 4),
('2017-02-10', 'cancelada', 'renovacion', 1054, 5),

('2015-02-18', 'activa', 'primera vez', 1055, 1),
('2015-08-14', 'activa', 'renovacion', 1055, 2),
('2016-02-17', 'activa', 'renovacion', 1055, 3),
('2016-08-12', 'aplazada', 'renovacion', 1055, 4),

('2016-08-08', 'activa', 'primera vez', 1056, 4),
('2017-02-12', 'activa', 'renovacion', 1056, 5),
('2017-08-11', 'activa', 'renovacion', 1056, 6),

('2015-02-20', 'activa', 'primera vez', 1057, 1),
('2015-08-13', 'cancelada', 'renovacion', 1057, 2),
('2016-02-18', 'activa', 'renovacion', 1057, 3),
('2016-08-10', 'activa', 'reingreso', 1057, 4),

('2015-02-19', 'activa', 'primera vez', 1058, 1),
('2015-08-11', 'activa', 'renovacion', 1058, 2),
('2016-02-15', 'activa', 'renovacion', 1058, 3),
('2016-08-09', 'activa', 'renovacion', 1058, 4),
('2017-02-15', 'aplazada', 'reingreso', 1058, 6),

('2015-08-10', 'activa', 'primera vez', 1059, 2),
('2016-02-12', 'activa', 'renovacion', 1059, 3),
('2016-08-11', 'cancelada', 'renovacion', 1059, 4),

-- ...
('2016-02-14', 'activa', 'primera vez', 1099, 3),
('2016-08-09', 'activa', 'renovacion', 1099, 4),
('2017-02-11', 'activa', 'renovacion', 1099, 5),
('2017-08-08', 'aplazada', 'reingreso', 1099, 6),
('2015-08-14', 'activa', 'primera vez', 1100, 2),
('2016-02-17', 'activa', 'renovacion', 1100, 3),
('2016-08-12', 'aplazada', 'renovacion', 1100, 4),
('2017-02-13', 'activa', 'renovacion', 1100, 5),

('2015-02-21', 'activa', 'primera vez', 1101, 1),
('2015-08-13', 'activa', 'renovacion', 1101, 2),
('2016-02-19', 'activa', 'renovacion', 1101, 3),
('2016-08-15', 'activa', 'renovacion', 1101, 4),

('2016-02-18', 'activa', 'primera vez', 1102, 3),
('2016-08-10', 'cancelada', 'renovacion', 1102, 4),
('2017-02-14', 'activa', 'renovacion', 1102, 5),

('2015-02-19', 'activa', 'primera vez', 1103, 1),
('2015-08-14', 'activa', 'renovacion', 1103, 2),
('2016-02-17', 'activa', 'renovacion', 1103, 3),
('2016-08-12', 'activa', 'renovacion', 1103, 4),
('2017-02-11', 'aplazada', 'reingreso', 1103, 6),

('2016-08-09', 'activa', 'primera vez', 1104, 4),
('2017-02-13', 'activa', 'renovacion', 1104, 5),
('2017-08-08', 'activa', 'renovacion', 1104, 6),

('2015-08-12', 'activa', 'primera vez', 1105, 2),
('2016-02-15', 'activa', 'renovacion', 1105, 3),
('2016-08-11', 'activa', 'renovacion', 1105, 4),
('2017-02-14', 'cancelada', 'reingreso', 1105, 5),

('2015-02-20', 'activa', 'primera vez', 1106, 1),
('2015-08-15', 'activa', 'renovacion', 1106, 2),
('2016-02-18', 'activa', 'renovacion', 1106, 3),

('2015-02-18', 'activa', 'primera vez', 1107, 1),
('2015-08-14', 'aplazada', 'renovacion', 1107, 2),
('2016-02-16', 'activa', 'renovacion', 1107, 3),
('2016-08-13', 'activa', 'renovacion', 1107, 4),
('2017-02-12', 'activa', 'reingreso', 1107, 6),

('2016-02-17', 'activa', 'primera vez', 1108, 3),
('2016-08-12', 'activa', 'renovacion', 1108, 4),
('2017-02-10', 'activa', 'renovacion', 1108, 5),

('2015-08-13', 'activa', 'primera vez', 1109, 2),
('2016-02-18', 'cancelada', 'renovacion', 1109, 3),
('2016-08-11', 'activa', 'renovacion', 1109, 4),
('2017-02-15', 'activa', 'renovacion', 1109, 5),

-- ...
('2016-02-15', 'activa', 'primera vez', 1149, 3),
('2016-08-10', 'activa', 'renovacion', 1149, 4),
('2017-02-14', 'cancelada', 'renovacion', 1149, 5),
('2017-08-09', 'activa', 'reingreso', 1149, 6);


INSERT INTO MatriculaSeccion (fecha_inscripcion, estado, id_matricula, id_seccion) VALUES
('2015-02-23', 'inscrito', 1, 15),
('2015-02-23', 'inscrito', 1, 48),
('2015-02-24', 'retirado', 1, 79),
('2015-02-25', 'inscrito', 1, 112),
('2015-02-25', 'inscrito', 1, 151),

('2015-08-16', 'inscrito', 2, 3),
('2015-08-17', 'inscrito', 2, 58),
('2015-08-17', 'transferido', 2, 84),
('2015-08-18', 'inscrito', 2, 133),
('2015-08-19', 'inscrito', 2, 190),

('2016-02-21', 'inscrito', 3, 6),
('2016-02-22', 'inscrito', 3, 54),
('2016-02-23', 'inscrito', 3, 95),
('2016-02-23', 'retirado', 3, 140),

('2016-08-15', 'inscrito', 4, 12),
('2016-08-16', 'inscrito', 4, 76),
('2016-08-17', 'inscrito', 4, 124),
('2016-08-18', 'inscrito', 4, 158),
('2016-08-19', 'transferido', 4, 189),

('2017-02-14', 'inscrito', 5, 4),
('2017-02-15', 'inscrito', 5, 60),
('2017-02-15', 'inscrito', 5, 111),
('2017-02-16', 'retirado', 5, 165),

('2015-02-22', 'inscrito', 6, 10),
('2015-02-23', 'inscrito', 6, 52),
('2015-02-24', 'inscrito', 6, 97),
('2015-02-25', 'inscrito', 6, 138),
('2015-02-25', 'transferido', 6, 177),

('2015-08-15', 'inscrito', 7, 22),
('2015-08-16', 'inscrito', 7, 69),
('2015-08-17', 'retirado', 7, 109),
('2015-08-18', 'inscrito', 7, 147),

('2016-02-20', 'inscrito', 8, 8),
('2016-02-21', 'inscrito', 8, 41),
('2016-02-21', 'inscrito', 8, 88),
('2016-02-22', 'inscrito', 8, 126),
('2016-02-23', 'inscrito', 8, 172),

('2016-08-14', 'inscrito', 9, 5),
('2016-08-15', 'inscrito', 9, 36),
('2016-08-16', 'retirado', 9, 82),
('2016-08-17', 'inscrito', 9, 130),
('2016-08-17', 'inscrito', 9, 180),

('2017-02-12', 'inscrito', 10, 17),
('2017-02-13', 'inscrito', 10, 66),
('2017-02-14', 'transferido', 10, 114),
('2017-02-15', 'inscrito', 10, 156),

-- ...
('2015-02-22', 'inscrito', 50, 13),
('2015-02-23', 'inscrito', 50, 47),
('2015-02-23', 'inscrito', 50, 94),
('2015-02-24', 'retirado', 50, 132),
('2015-02-25', 'inscrito', 50, 176),

('2015-08-18', 'inscrito', 51, 14),
('2015-08-19', 'inscrito', 51, 57),
('2015-08-20', 'retirado', 51, 106),
('2015-08-21', 'inscrito', 51, 144),
('2015-08-21', 'inscrito', 51, 189),

('2016-02-20', 'inscrito', 52, 9),
('2016-02-21', 'inscrito', 52, 45),
('2016-02-22', 'transferido', 52, 93),
('2016-02-23', 'inscrito', 52, 135),

('2016-08-13', 'inscrito', 53, 19),
('2016-08-14', 'inscrito', 53, 65),
('2016-08-15', 'inscrito', 53, 102),
('2016-08-16', 'retirado', 53, 146),
('2016-08-17', 'inscrito', 53, 178),

('2017-02-15', 'inscrito', 54, 7),
('2017-02-16', 'inscrito', 54, 39),
('2017-02-17', 'inscrito', 54, 91),
('2017-02-18', 'transferido', 54, 128),
('2017-02-18', 'inscrito', 54, 175),

('2015-02-24', 'inscrito', 55, 12),
('2015-02-25', 'inscrito', 55, 50),
('2015-02-26', 'inscrito', 55, 98),
('2015-02-27', 'retirado', 55, 137),

('2015-08-17', 'inscrito', 56, 24),
('2015-08-18', 'inscrito', 56, 72),
('2015-08-19', 'inscrito', 56, 119),
('2015-08-20', 'inscrito', 56, 152),
('2015-08-21', 'transferido', 56, 188),

('2016-02-21', 'inscrito', 57, 16),
('2016-02-22', 'inscrito', 57, 53),
('2016-02-23', 'retirado', 57, 100),
('2016-02-24', 'inscrito', 57, 141),

('2016-08-12', 'inscrito', 58, 20),
('2016-08-13', 'inscrito', 58, 67),
('2016-08-14', 'transferido', 58, 113),
('2016-08-15', 'inscrito', 58, 159),
('2016-08-16', 'inscrito', 58, 182),

('2017-02-13', 'inscrito', 59, 11),
('2017-02-14', 'inscrito', 59, 46),
('2017-02-15', 'retirado', 59, 85),
('2017-02-16', 'inscrito', 59, 134),

('2015-02-23', 'inscrito', 60, 21),
('2015-02-24', 'inscrito', 60, 71),
('2015-02-25', 'inscrito', 60, 123),
('2015-02-26', 'transferido', 60, 155),
('2015-02-27', 'inscrito', 60, 192),

-- ...
('2015-08-18', 'inscrito', 100, 8),
('2015-08-19', 'inscrito', 100, 49),
('2015-08-20', 'inscrito', 100, 92),
('2015-08-21', 'retirado', 100, 136),
('2015-08-22', 'inscrito', 100, 179);



INSERT INTO Calificacion (nota_parcial1, nota_parcial2, nota_parcial3, nota_final, fecha_calificacion, observaciones, estado, id_matricula_seccion) VALUES
(15.50, 14.00, 16.00, 15.17, '2024-06-20', NULL, 'aprobado', 1),
(12.00, 13.50, 11.00, 12.17, '2024-06-20', NULL, 'aprobado', 2),
(9.00, 10.50, 8.50, 9.33, '2024-06-20', 'Debe reforzar asistencia', 'reprobado', 3),
(17.00, 16.50, 18.00, 17.17, '2024-06-20', NULL, 'aprobado', 4),
(NULL, NULL, NULL, NULL, NULL, 'Evaluación final pendiente', 'pendiente', 5),

(14.50, 13.00, 15.00, 14.17, '2024-06-20', NULL, 'aprobado', 6),
(11.00, 12.50, 10.00, 11.17, '2024-06-20', NULL, 'aprobado', 7),
(7.50, 9.00, 8.00, 8.17, '2024-06-20', 'Debe reforzar estudio', 'reprobado', 8),
(16.00, 15.00, 16.50, 15.83, '2024-06-20', NULL, 'aprobado', 9),
(13.50, 14.00, 12.50, 13.33, '2024-06-20', NULL, 'aprobado', 10),

(10.00, 9.50, 10.50, 10.00, '2024-06-20', 'Debe mejorar en prácticas', 'reprobado', 11),
(15.00, 14.50, 14.00, 14.50, '2024-06-20', NULL, 'aprobado', 12),
(NULL, NULL, NULL, NULL, NULL, 'Notas aún en proceso', 'en proceso', 13),
(17.50, 16.00, 17.00, 16.83, '2024-06-20', NULL, 'aprobado', 14),
(12.50, 13.00, 14.00, 13.17, '2024-06-20', NULL, 'aprobado', 15),

(8.00, 9.00, 7.50, 8.17, '2024-06-20', 'Reprobado por baja nota', 'reprobado', 16),
(11.50, 12.00, 12.50, 12.00, '2024-06-20', NULL, 'aprobado', 17),
(14.00, 15.50, 13.50, 14.33, '2024-06-20', NULL, 'aprobado', 18),
(16.50, 17.00, 16.00, 16.50, '2024-06-20', NULL, 'aprobado', 19),
(NULL, NULL, NULL, NULL, NULL, 'Evaluación aplazada', 'pendiente', 20),

(10.50, 11.00, 12.00, 11.17, '2024-06-20', NULL, 'aprobado', 21),
(13.00, 12.50, 11.50, 12.33, '2024-06-20', NULL, 'aprobado', 22),
(9.50, 10.00, 9.00, 9.50, '2024-06-20', 'Debe asistir a tutorías', 'reprobado', 23),
(15.00, 14.50, 15.50, 15.00, '2024-06-20', NULL, 'aprobado', 24),
(12.00, 13.50, 14.00, 13.17, '2024-06-20', NULL, 'aprobado', 25);

INSERT INTO Asistencia (fecha, estado, observaciones, id_matricula_seccion, id_horario) VALUES
('2024-03-04', 'presente', NULL, 1, 5),
('2024-03-06', 'tardanza', 'Llegó 10 minutos tarde', 1, 5),
('2024-03-08', 'presente', NULL, 1, 5),
('2024-03-11', 'ausente', 'Falta sin aviso', 1, 5),
('2024-03-13', 'presente', NULL, 1, 5),

('2024-03-05', 'presente', NULL, 2, 14),
('2024-03-07', 'presente', NULL, 2, 14),
('2024-03-09', 'justificado', 'Enfermedad certificada', 2, 14),
('2024-03-12', 'presente', NULL, 2, 14),
('2024-03-14', 'presente', NULL, 2, 14),

('2024-03-04', 'presente', NULL, 3, 22),
('2024-03-06', 'presente', NULL, 3, 22),
('2024-03-08', 'tardanza', 'Llegó 5 minutos tarde', 3, 22),
('2024-03-11', 'presente', NULL, 3, 22),

('2024-03-05', 'ausente', 'Falta sin aviso', 4, 31),
('2024-03-07', 'presente', NULL, 4, 31),
('2024-03-09', 'presente', NULL, 4, 31),
('2024-03-12', 'presente', NULL, 4, 31),

('2024-03-04', 'presente', NULL, 5, 7),
('2024-03-06', 'presente', NULL, 5, 7),
('2024-03-08', 'presente', NULL, 5, 7),
('2024-03-11', 'tardanza', 'Llegó 20 minutos tarde', 5, 7),

('2024-03-05', 'presente', NULL, 6, 18),
('2024-03-07', 'justificado', 'Licencia por viaje', 6, 18),
('2024-03-09', 'presente', NULL, 6, 18),
('2024-03-12', 'presente', NULL, 6, 18),

('2024-03-04', 'presente', NULL, 7, 26),
('2024-03-06', 'presente', NULL, 7, 26),
('2024-03-08', 'ausente', 'Falta sin aviso', 7, 26),
('2024-03-11', 'presente', NULL, 7, 26),

('2024-03-05', 'presente', NULL, 8, 11),
('2024-03-07', 'presente', NULL, 8, 11),
('2024-03-09', 'presente', NULL, 8, 11),
('2024-03-12', 'presente', NULL, 8, 11),

('2024-03-04', 'tardanza', 'Llegó 8 minutos tarde', 9, 34),
('2024-03-06', 'presente', NULL, 9, 34),
('2024-03-08', 'presente', NULL, 9, 34),
('2024-03-11', 'presente', NULL, 9, 34),

('2024-03-05', 'presente', NULL, 10, 20),
('2024-03-07', 'presente', NULL, 10, 20),
('2024-03-09', 'ausente', 'Falta sin aviso', 10, 20),
('2024-03-12', 'presente', NULL, 10, 20);

