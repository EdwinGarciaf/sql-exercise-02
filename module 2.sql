/* Definiendo columnas */

create table this_table_has_three_columns (
  this_is_a_character_column varchar2(100),
  this_is_a_number_column    number,
  this_is_a_date_column      date
);

/* Visualizando la información */

select table_name, column_name, data_type, data_length, data_precision, data_scale
from   user_tab_columns;

/* Ejercio - 3 Try it! - Agrega una columna llamada "toy_name" */

create table toys (
  toy_name_column varchar2(10)
);

select column_name, data_type, data_length
from   user_tab_columns
where  table_name = 'TOYS';

/* Tipos de datos de caracter */

/* Clob: Almacena una cantidad de hasta 4Gb de data */

create table character_data (
  varchar_10_col   varchar2(10),
  varchar_4000_col varchar2(4000),
  char_10_col      char(10),
  clob_col         clob
);

select column_name, data_type, data_length
from   user_tab_columns
where  table_name = 'CHARACTER_DATA';

/* Tipos de datos númericos */

number ( precision, scale );

/* Tipos númericos ANSI */

create table numeric_data (
  number_3_sf_2_dp  number(3, 2),
  number_3_sf_2     number(3, -2),
  number_5_sf_0_dp  number(5, 0),
  integer_col       integer,
  float_col         float(10),
  real_col          real,
  binary_float_col  binary_float,
  binary_double_col binary_double
);

select column_name, data_type, data_length, data_precision, data_scale
from   user_tab_columns
where  table_name = 'NUMERIC_DATA';

/* Fecha */

date('2018-02-14');

/* Fecha + Hora */

to_date ( '2018-07-23 09:00 AM', 'YYYY-MM-DD HH:MI AM' );

/* Marca del tiempo */

timestamp ('2018-02-14 09:00:00.123');
to_timestamp ( '2018-07-23 09:00:00.123 AM', 'YYYY-MM-DD HH:MI:SS.FF AM' );

/* Intervalos de tiempo */

create table datetime_data (
  date_col                      date,
  timestamp_with_3_frac_sec_col timestamp(3),
  timestamp_with_tz             timestamp with time zone,
  timestamp_with_local_tz       timestamp with local time zone,
  year_to_month_col             interval year to month,
  day_to_second_col             interval day to second
);

select column_name, data_type, data_length, data_precision, data_scale
from   user_tab_columns
where  table_name = 'DATETIME_DATA';

/* Tipos de datos binarios */

create table binary_data (
  raw_col  raw(1000),
  blob_col blob
);

select column_name, data_type, data_length, data_precision, data_scale
from   user_tab_columns
where  table_name = 'BINARY_DATA';

/* Ejercicio - 8 Try it! - Crea una tabla con múltiples columnas */

CREATE TABLE bricks (
  brick_id        NUMBER(20, 0),
  colour          VARCHAR2(10),
  price           NUMBER(10, 2),
  purchased_date  DATE
);

SELECT column_name, data_type, data_length, data_precision, data_scale
FROM   user_tab_columns
WHERE  table_name = 'BRICKS';

/* Agregar columnas a Tablas Existentes */

alter table this_table_has_three_columns add (
  this_is_a_timestamp_column    timestamp,
  this_is_a_binary_large_object blob
);

select column_name, data_type, data_length, data_precision, data_scale
from   user_tab_columns
where  table_name = 'THIS_TABLE_HAS_THREE_COLUMNS';

/* Quitando columnas de tablas existentes */

alter table this_table_has_three_columns drop (
  this_is_a_timestamp_column,
  this_is_a_binary_large_object
);

select column_name, data_type, data_length, data_precision, data_scale
from   user_tab_columns
where  table_name = 'THIS_TABLE_HAS_THREE_COLUMNS';

/* Ejercicio - 11 Try it! Añade columnas especificas a la tabla */

CREATE TABLE toys (
  toy_id            INTEGER,
  toy_name          VARCHAR2(100),
  cuddliness_factor INTEGER
);

/* Se agrega columna "weight" */

ALTER TABLE toys ADD weight NUMBER(8, 1);

/* Se quita el factor solicitado */

ALTER TABLE toys DROP COLUMN cuddliness_factor;

/* Visualiza columnas */

SELECT column_name, data_type, data_length, data_precision, data_scale
FROM   user_tab_columns
WHERE  table_name = 'TOYS';


