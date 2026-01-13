-- DB mi_financiera_demo 

-- Script para la creación de la tabla 'sucursal' en PostgreSQL
CREATE TABLE sucursal (
    id_sucursal SERIAL PRIMARY KEY,
    nombre_sucursal VARCHAR(50) NOT NULL,
    direccion VARCHAR(100) NOT NULL,
    telefono VARCHAR(15) NOT NULL,
    comentario TEXT
);
COMMENT ON TABLE sucursal IS 'Tabla que almacena información de las sucursales.';
COMMENT ON COLUMN sucursal.id_sucursal IS 'Clave primaria, identificador único de cada sucursal.';
COMMENT ON COLUMN sucursal.nombre_sucursal IS 'Nombre asignado a la sucursal.';
COMMENT ON COLUMN sucursal.direccion IS 'Dirección física detallada de la sucursal.';
COMMENT ON COLUMN sucursal.telefono IS 'Número de teléfono de contacto de la sucursal.';
COMMENT ON COLUMN sucursal.comentario IS 'Campo para cualquier comentario adicional sobre la sucursal.';
CREATE INDEX idx_nombre_sucursal ON sucursal(nombre_sucursal);

-- Script para la creación de la tabla 'cliente' en PostgreSQL
CREATE TABLE cliente (
    id_cliente SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido_paterno VARCHAR(50) NOT NULL,
    apellido_materno VARCHAR(50),
    direccion VARCHAR(100) NOT NULL,
    telefono VARCHAR(15) NOT NULL,
    email VARCHAR(100) CHECK (email ~* '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'),
    comentario TEXT
);
COMMENT ON TABLE cliente IS 'Tabla que almacena información de los clientes.';
COMMENT ON COLUMN cliente.id_cliente IS 'Clave primaria, identificador único de cada cliente.';
COMMENT ON COLUMN cliente.nombre IS 'Nombre del cliente.';
COMMENT ON COLUMN cliente.apellido_paterno IS 'Apellido paterno del cliente.';
COMMENT ON COLUMN cliente.apellido_materno IS 'Apellido materno del cliente. Opcional.';
COMMENT ON COLUMN cliente.direccion IS 'Dirección física del cliente.';
COMMENT ON COLUMN cliente.telefono IS 'Número de teléfono del cliente.';
COMMENT ON COLUMN cliente.email IS 'Correo electrónico del cliente. Opcional.';
COMMENT ON COLUMN cliente.comentario IS 'Espacio para cualquier comentario adicional sobre el cliente.';
CREATE INDEX idx_cliente_nombre_apellidos ON cliente(nombre, apellido_paterno, apellido_materno);

-- Script para la creación de la tabla 'empleado' en PostgreSQL
CREATE TABLE empleado (
    id_empleado SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido_paterno VARCHAR(50) NOT NULL,
    apellido_materno VARCHAR(50),
    id_sucursal INT,
    puesto VARCHAR(50) NOT NULL,
    comentario TEXT,
	FOREIGN KEY (id_sucursal) REFERENCES sucursal(id_sucursal)
);
COMMENT ON TABLE empleado IS 'Tabla que almacena información sobre los empleados.';
COMMENT ON COLUMN empleado.id_empleado IS 'Clave primaria, identificador único de cada empleado.';
COMMENT ON COLUMN empleado.nombre IS 'Nombre del empleado.';
COMMENT ON COLUMN empleado.apellido_paterno IS 'Apellido paterno del empleado.';
COMMENT ON COLUMN empleado.apellido_materno IS 'Apellido materno del empleado. Opcional.';
COMMENT ON COLUMN empleado.id_sucursal IS 'Clave foránea que vincula al empleado con su sucursal.';
COMMENT ON COLUMN empleado.puesto IS 'Cargo o posición que el empleado ocupa en la empresa.';
COMMENT ON COLUMN empleado.comentario IS 'Espacio para cualquier comentario adicional sobre el empleado.';
CREATE INDEX idx_empleado_sucursal ON empleado(id_sucursal);
CREATE INDEX idx_empleado_nombre_apellidos ON empleado(nombre, apellido_paterno, apellido_materno);


-- Script para la creación de la tabla 'prestamo' en PostgreSQL
CREATE TABLE prestamo (
id_prestamo SERIAL PRIMARY KEY,
id_cliente INT NOT NULL,
id_empleado INT NOT NULL,
monto_credito DECIMAL(12,2) NOT NULL,
monto_intereses DECIMAL(12,2) NOT NULL,
monto_comisiones DECIMAL(12,2) NOT NULL,
interes_anual DECIMAL(5,2) NOT NULL,
fecha_inicio DATE NOT NULL,
plazo INT NOT NULL,
comentario TEXT  NOT NULL,
estatus_credito  VARCHAR(15) DEFAULT 'Activo',
 FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente),
 FOREIGN KEY (id_empleado) REFERENCES empleado(id_empleado)
);

COMMENT ON TABLE prestamo IS 'Tabla que almacena información de los préstamos otorgados a los clientes.';
COMMENT ON COLUMN prestamo.id_prestamo IS 'Clave primaria, identificador único de cada préstamo.';
COMMENT ON COLUMN prestamo.id_cliente IS 'Clave foránea que vincula el préstamo con un cliente específico.';
COMMENT ON COLUMN prestamo.monto_credito IS 'Cantidad total de crédito otorgado en el préstamo.';
COMMENT ON COLUMN prestamo.monto_intereses IS 'Monto total de intereses asociados al préstamo.';
COMMENT ON COLUMN prestamo.monto_comisiones IS 'Total de comisiones aplicadas al préstamo.';
COMMENT ON COLUMN prestamo.interes_anual IS 'Tasa de interés anual aplicada al préstamo.';
COMMENT ON COLUMN prestamo.fecha_inicio IS 'Fecha en la que el préstamo comienza.';
COMMENT ON COLUMN prestamo.plazo IS 'Duración total del préstamo expresada en meses.';
COMMENT ON COLUMN prestamo.comentario IS 'Espacio para cualquier comentario adicional sobre el préstamo.';
CREATE INDEX idx_prestamo_cliente ON prestamo(id_cliente);
CREATE INDEX idx_prestamo_empleado ON prestamo(id_empleado);
CREATE INDEX idx_prestamo_fecha_inicio ON prestamo(fecha_inicio);



-- Script para la creación de la tabla 'calendario_pago' en PostgreSQL
CREATE TABLE calendario_pago (
id_calendario SERIAL PRIMARY KEY,
id_prestamo INT NOT NULL,
fecha_pago DATE NOT NULL,
monto_credito DECIMAL(12,2) NOT NULL,
monto_intereses DECIMAL(12,2) NOT NULL,
monto_comisiones DECIMAL(12,2) NOT NULL,
comentario TEXT,
FOREIGN KEY (id_prestamo) REFERENCES prestamo(id_prestamo)
);

COMMENT ON TABLE calendario_pago IS 'Tabla que almacena el calendario de pagos para los préstamos.';
COMMENT ON COLUMN calendario_pago.id_calendario IS 'Clave primaria, identificador único de cada entrada en el calendario de pagos.';
COMMENT ON COLUMN calendario_pago.id_prestamo IS 'Clave foránea que vincula la entrada del calendario con un préstamo específico.';
COMMENT ON COLUMN calendario_pago.fecha_pago IS 'Fecha programada para realizar el pago.';
COMMENT ON COLUMN calendario_pago.monto_credito IS 'Cantidad de crédito que se debe pagar en esta fecha.';
COMMENT ON COLUMN calendario_pago.monto_intereses IS 'Cantidad de intereses que se deben pagar en esta fecha.';
COMMENT ON COLUMN calendario_pago.monto_comisiones IS 'Cantidad de comisiones que sedeben pagar en esta fecha.';
COMMENT ON COLUMN calendario_pago.comentario IS 'Espacio para cualquier comentario adicional sobre el calendario de pagos.';
CREATE INDEX idx_calendario_prestamo_fecha ON calendario_pago(id_prestamo, fecha_pago);

-- Script para la creación de la tabla 'seguimiento_cobro' en PostgreSQL
CREATE TABLE seguimiento_cobro (
id_seguimiento SERIAL PRIMARY KEY,
id_prestamo INT NOT NULL,
fecha_seguimiento DATE NOT NULL,
detalle TEXT NOT NULL,
comentario TEXT,
FOREIGN KEY (id_prestamo) REFERENCES prestamo(id_prestamo)
);

COMMENT ON TABLE seguimiento_cobro IS 'Tabla que almacena los seguimientos de cobro de los préstamos.';
COMMENT ON COLUMN seguimiento_cobro.id_seguimiento IS 'Clave primaria, identificador único de cada seguimiento de cobro.';
COMMENT ON COLUMN seguimiento_cobro.id_prestamo IS 'Clave foránea que vincula el seguimiento con un préstamo específico.';
COMMENT ON COLUMN seguimiento_cobro.fecha_seguimiento IS 'Fecha en la que se lleva a cabo el seguimiento.';
COMMENT ON COLUMN seguimiento_cobro.detalle IS 'Descripción detallada de las acciones o eventos ocurridos durante el seguimiento.';
COMMENT ON COLUMN seguimiento_cobro.comentario IS 'Espacio para cualquier comentario adicional sobre el seguimiento.';
CREATE INDEX idx_seguimiento_prestamo_fecha ON seguimiento_cobro(id_prestamo, fecha_seguimiento);


CREATE TABLE pago_credito (
    id_pago SERIAL PRIMARY KEY,
    id_prestamo INT NOT NULL,
    monto_credito DECIMAL(12, 2),
    monto_intereses DECIMAL(12, 2),
    monto_comisiones DECIMAL(12, 2),
    fecha_pago DATE NOT NULL,
    comentario TEXT,
    FOREIGN KEY (id_prestamo) REFERENCES prestamo(id_prestamo)
);

-- Comentarios para la tabla y sus columnas
COMMENT ON TABLE pago_credito IS 'Tabla que almacena los pagos realizados de los préstamos.';

COMMENT ON COLUMN pago_credito.id_pago IS 'Identificador único para cada pago, autoincrementado.';
COMMENT ON COLUMN pago_credito.id_prestamo IS 'Identificador del préstamo asociado a este pago. Referencia a la tabla prestamo.';
COMMENT ON COLUMN pago_credito.monto_credito IS 'Monto del crédito pagado en este pago específico.';
COMMENT ON COLUMN pago_credito.monto_intereses IS 'Monto de los intereses pagados en este pago.';
COMMENT ON COLUMN pago_credito.monto_comisiones IS 'Monto de las comisiones pagadas en este pago.';
COMMENT ON COLUMN pago_credito.fecha_pago IS 'Fecha en la que se realiza el pago.';
COMMENT ON COLUMN pago_credito.comentario IS 'Campo para cualquier comentario adicional sobre el pago.';


CREATE INDEX idx_pago_credito_prestamo_fecha ON pago_credito(id_prestamo, fecha_pago);



-------Inicia Tarjeta de credito 


CREATE TABLE tarjeta_credito (
    id_tarjeta SERIAL PRIMARY KEY,
    id_cliente INT NOT NULL,
    limite_credito DECIMAL(12, 2) NOT NULL,
    saldo_actual DECIMAL(12, 2) NOT NULL DEFAULT 0,
    fecha_emision DATE NOT NULL,
    fecha_vencimiento DATE NOT NULL,
    estatus VARCHAR(15) DEFAULT 'Activa',
    comentario TEXT,
	num_tarjeta VARCHAR(19) NOT null,
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente)
);


ALTER TABLE tarjeta_credito
ADD CONSTRAINT unique_num_tarjeta UNIQUE (num_tarjeta);


-- Comentarios para la tabla tarjeta_credito y sus campos
COMMENT ON TABLE tarjeta_credito IS 'Almacena la información de las tarjetas de crédito emitidas a los clientes';
COMMENT ON COLUMN tarjeta_credito.id_tarjeta IS 'Identificador único para cada tarjeta de crédito';
COMMENT ON COLUMN tarjeta_credito.id_cliente IS 'Identificador del cliente al que se emite la tarjeta';
COMMENT ON COLUMN tarjeta_credito.limite_credito IS 'Límite de crédito asignado a la tarjeta';
COMMENT ON COLUMN tarjeta_credito.saldo_actual IS 'Saldo actual de la tarjeta';
COMMENT ON COLUMN tarjeta_credito.fecha_emision IS 'Fecha de emisión de la tarjeta';
COMMENT ON COLUMN tarjeta_credito.fecha_vencimiento IS 'Fecha de vencimiento de la tarjeta';
COMMENT ON COLUMN tarjeta_credito.estatus IS 'Estatus actual de la tarjeta (p.ej., Activa, Cancelada)';
COMMENT ON COLUMN tarjeta_credito.comentario IS 'Campo opcional para comentarios adicionales';

-- Índice para mejorar la búsqueda por id_cliente en tarjeta_credito
CREATE INDEX idx_tarjeta_credito_id_cliente ON tarjeta_credito(id_cliente);



-- Creación de la tabla campana_fidelidad_cliente
CREATE TABLE campana_fidelidad_cliente (
    id_campana SERIAL PRIMARY KEY,
    id_cliente INT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    objetivo VARCHAR(100),
    recompensa VARCHAR(100),
    comentario TEXT,
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente)
);

-- Comentarios para la tabla campana_fidelidad_cliente y sus campos
COMMENT ON TABLE campana_fidelidad_cliente IS 'Registra las campañas de fidelidad dirigidas a clientes';
COMMENT ON COLUMN campana_fidelidad_cliente.id_campana IS 'Identificador único de cada campaña';
COMMENT ON COLUMN campana_fidelidad_cliente.id_cliente IS 'Identificador del cliente objetivo de la campaña';
COMMENT ON COLUMN campana_fidelidad_cliente.nombre IS 'Nombre de la campaña';
COMMENT ON COLUMN campana_fidelidad_cliente.descripcion IS 'Descripción detallada de la campaña';
COMMENT ON COLUMN campana_fidelidad_cliente.fecha_inicio IS 'Fecha de inicio de la campaña';
COMMENT ON COLUMN campana_fidelidad_cliente.fecha_fin IS 'Fecha de finalización de la campaña';
COMMENT ON COLUMN campana_fidelidad_cliente.objetivo IS 'Objetivo de la campaña';
COMMENT ON COLUMN campana_fidelidad_cliente.recompensa IS 'Recompensa ofrecida en la campaña';
COMMENT ON COLUMN campana_fidelidad_cliente.comentario IS 'Campo opcional para comentarios adicionales';

-- Índice para mejorar la búsqueda por id_cliente en campana_fidelidad_cliente
CREATE INDEX idx_campana_fidelidad_cliente_id_cliente ON campana_fidelidad_cliente(id_cliente);




-- Creación de la tabla movimiento_tarjeta_credito
CREATE TABLE movimiento_tarjeta_credito (
    id_movimiento SERIAL PRIMARY KEY,
    id_tarjeta INT NOT NULL,
    fecha_movimiento DATE NOT NULL,
    tipo_movimiento VARCHAR(20) NOT NULL,
    monto DECIMAL(12, 2) NOT NULL,
    descripcion TEXT,
    FOREIGN KEY (id_tarjeta) REFERENCES tarjeta_credito(id_tarjeta)
);

-- Comentarios para la tabla movimiento_tarjeta_credito y sus campos
COMMENT ON TABLE movimiento_tarjeta_credito IS 'Almacena los movimientos financieros realizados con las tarjetas de crédito';
COMMENT ON COLUMN movimiento_tarjeta_credito.id_movimiento IS 'Identificador único de cada movimiento';
COMMENT ON COLUMN movimiento_tarjeta_credito.id_tarjeta IS 'Identificador de la tarjeta utilizada en el movimiento';
COMMENT ON COLUMN movimiento_tarjeta_credito.fecha_movimiento IS 'Fecha en la que se realizó el movimiento';
COMMENT ON COLUMN movimiento_tarjeta_credito.tipo_movimiento IS 'Tipo de movimiento (p.ej., compra, pago)';
COMMENT ON COLUMN movimiento_tarjeta_credito.monto IS 'Monto del movimiento';
COMMENT ON COLUMN movimiento_tarjeta_credito.descripcion IS 'Descripción detallada del movimiento';

-- Índices para mejorar la búsqueda y rendimiento
CREATE INDEX idx_movimiento_tarjeta_credito_id_tarjeta ON movimiento_tarjeta_credito(id_tarjeta);
CREATE INDEX idx_movimiento_tarjeta_credito_fecha_movimiento ON movimiento_tarjeta_credito(fecha_movimiento);



CREATE TABLE public.dw_historico_saldo (
	id_historico serial4 NOT NULL,
	fecha_cierre date NOT NULL,
	id_cliente int4 NOT NULL,
	id_empleado int4 NOT NULL,
	id_prestamo int4 NOT NULL,
	fecha_inicio date NOT NULL,
	fecha_ultimo_pago date NULL,
	saldo_monto_credito numeric(10, 2) NULL,
	saldo_monto_intereses numeric(10, 2) NULL,
	saldo_monto_comisiones numeric(10, 2) NULL,
	listado_pagos_monto_credito text NULL,
	listado_pagos_monto_intereses text NULL,
	listado_pagos_monto_comisiones text NULL,
	fecha_hora_generacion timestamp NULL DEFAULT CURRENT_TIMESTAMP,
	CONSTRAINT dw_historico_saldo_pkey PRIMARY KEY (id_historico)
);