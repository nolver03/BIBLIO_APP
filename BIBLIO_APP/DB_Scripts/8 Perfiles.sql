---- PERFILES

--USUARIOS

-- PERFIL PARA USUARIOS GENERALES que les crea limites
CREATE PROFILE PERFIL_USUARIO LIMIT

--Limita a 5 sesiones simultáneas por usuario con este perfil, ejemplo si un usuario intenta abrir una sexta sesion se le denegará
  SESSIONS_PER_USER      5

--Establecer un limite de CPU por cada llamada a SQL o PL/SQL  5000 = 50 segundos si la consulta consume más se aborta con error
  CPU_PER_CALL           5000

--Tiempo inactivo permitido en minutos antes de que la sesión se cierre automáticamente.
--aquí si pasan 60 minutos sin actividad la sesión se cerrará
  IDLE_TIME              60

--Duración maxima de la contraseña en días
  PASSWORD_LIFE_TIME     30

--Prohíbe reusar contraseñas antiguas durante 30 días.
--Aunque cambies la clave, no puedes volver a usar una antigua hasta pasado este tiempo.
  PASSWORD_REUSE_TIME    30

--Prohíbe reusar una contraseña antigua hasta que se hayan usado 30 contraseñas diferentes.
--Evita que un usuario alterne entre unas pocas contraseñas.
  PASSWORD_REUSE_MAX     30

--Indica sin función de verificacion personalizada
--En Oracle se pueden definir funciones que verifiquen la fortaleza de la contraseña
--en este no se una ninguna
  PASSWORD_VERIFY_FUNCTION NULL

--Tiempo (en días) que la cuenta permanece bloqueada tras demasiados intentos fallidos
--Aquí: 3 días bloqueada si se exceden los intentos
  PASSWORD_LOCK_TIME     3

--Periodo de gracia en días después de la expiración de la contraseña
--Usuario recibe aviso para cambiarla pero aún puede conectarse
--Después del periodo, la cuenta se bloquea hasta cambio de contraseña
  PASSWORD_GRACE_TIME    3

--Número de intentos fallidos de inicio de sesión antes de bloquear la cuenta
--Aquí 5 intentos erróneos => cuenta bloqueada
  FAILED_LOGIN_ATTEMPTS  5;

-- PERFIL PARA DOCENTE
CREATE PROFILE PERFIL_DOCENTE LIMIT -- se crea un perfil llamado perfil docente
  SESSIONS_PER_USER      3			-- Máximo 3 sesiones simultáneas por usuario. El mismo usuario no puede tener más de 3 conexiones activas al mismo tiempo.
  CPU_PER_CALL           9000		-- Limita el tiempo de CPU por llamada (unidad = centésimas de segundo).Significa 90 segundos de CPU por ejecución de una instrucción (query, procedimiento, etc.). Si la llamada consume más CPU, se cancela.
  IDLE_TIME              30			-- Tiempo inactivo máximo en minutos antes de desconectar la sesión. Si el usuario no realiza ninguna actividad durante 30 minutos, Oracle cerrará su sesión.
  PASSWORD_LIFE_TIME     15			-- Vida útil de la contraseña: 15 días. El usuario debe cambiar su contraseña cada 15 días.
  PASSWORD_REUSE_TIME    30			-- No puede reusar una contraseña antigua en un plazo de 30 días. Evita que el usuario cambie la contraseña y vuelva enseguida a la anterior.
  PASSWORD_REUSE_MAX     30			-- El usuario no puede reutilizar las últimas 30 contraseñas. Refuerza la política de evitar contraseñas repetidas.
  PASSWORD_VERIFY_FUNCTION NULL		-- No se aplica función de verificación de contraseña. No hay chequeo de complejidad (mayúsculas, dígitos, etc.). Puedes cambiarlo para forzar reglas más fuertes con una función PL/SQL.	
  PASSWORD_LOCK_TIME     3			-- Tiempo de bloqueo de la cuenta tras llegar al límite de intentos fallidos. Bloquea la cuenta por 3 días si se alcanzan los intentos fallidos configurados.
  PASSWORD_GRACE_TIME    3			-- Periodo de gracia de 3 días para cambiar la contraseña tras expirar. El usuario recibe advertencias y puede conectarse 3 días más antes de que se bloquee el acceso.
  FAILED_LOGIN_ATTEMPTS  3;			-- Máximo 3 intentos de login fallidos antes de bloquear la cuenta. Protege contra ataques de fuerza bruta.

-- PERFIL PARA BIBLIOTECARIO
CREATE PROFILE PERFIL_BIBLIOTECARIO LIMIT
  SESSIONS_PER_USER      1
  CPU_PER_CALL           10000
  IDLE_TIME              15
  PASSWORD_LIFE_TIME     7
  PASSWORD_REUSE_TIME    12
  PASSWORD_REUSE_MAX     12
  PASSWORD_VERIFY_FUNCTION NULL
  PASSWORD_LOCK_TIME     1
  PASSWORD_GRACE_TIME    1
  FAILED_LOGIN_ATTEMPTS  3;


-----------------------------------------------  ASIGNAR PERFILES  --------------------------------------------------------------.
--USUARIOS
-- USUARIOS GENERALES
ALTER USER MariaUser PROFILE PERFIL_BIBLIOTECARIO; 
ALTER USER CarlosUser PROFILE PERFIL_DOCENTE; 
ALTER USER LuciaUser PROFILE PERFIL_DOCENTE;
ALTER USER DiegoUser PROFILE PERFIL_USUARIO; 
ALTER USER ValeriaUser PROFILE PERFIL_USUARIO; 



