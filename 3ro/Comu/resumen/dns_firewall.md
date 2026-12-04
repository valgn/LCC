# Unidad: DNS (Domain Name System)

## 1. Fundamentos y Arquitectura

- **Dominio vs. Zona:** Un dominio es el nombre legible que identifica una pagina de internet, mientras que la zona es un espacio administrativo en donde se guardan registros que dicen como funciona ese dominio y subdominios. Un **dominio delegado** significa que el dominio principal no se encarga de él, sino que se lo delega a otro servidor.
- **Respuestas autoritativas vs. no autoritativas:** Una respuesta autoritativa proviene directamente del servidor dueño del registro original del dominio. Una no autoritativa, proviene de la cache de un servidor intermediario.

---

## 2. Tipos de Servidores DNS

| Tipo de servidor | Función principal / Comportamiento |
| :--- | :--- |
| **Maestro (*Master*)** | Define uno o mas archivos de zona para los que este está autorizado |
| **Esclavo (*Slave*)** | Obtiene sus datos de zona utilizando la operacion de transferencia de zona y responderá como autorizado |
| **Caché / Resolvedor** | Puede manejar consultas recursivas y rastrear datos DNS de otros servidores. Cuando tiene la respuesta de la consulta del cliente, además de hacersela saber, la guarda localmente. |
| **Forward** | Desde la perspectiva del cliente es igual al DNS Cache. No hace consultas recursivas por si mismo, en cambio, envia todos los requerimientos a un resolvedor y cachea el resultado |
| **Oculto (*Stealth / Hidden*)** | No aparece en ningun registro NS visible del dominio. Se utiliza cuando la organizacion no quiere que el resto mire a los hosts internos |
| **Solo autoritativo** | Solo da respuestas autoritativas y no cachea |
| **Split-Horizon** | Es usado para dar respuestas (Direcciones IP) diferentes según el origen/fuente de la consulta |

- **Coexistencia en un mismo proceso (pregunta de final):**
  - ¿Pueden convivir maestro, esclavo y caché en un mismo proceso DNS?: Si pueden y esto se configura en nivel zona (named.conf) 


---

## 3. Tipos de Consultas y Resolución

- **Consulta recursiva:** Devuelve siempre la respuesta a la pregunta o un mensaje de error. Los servidores DNS no estan obligados a soportar este tipo de consulta.
- **Consulta iterativa (no recursiva):** Pueden devolver la respuesta completa o una referencia. Esta tipicamente contiene una lista de los servidores de nombres para el siguiente nivel de jerarquia DNS para seguir buscando.
- **Flujo típico de una consulta DNS:** *(cliente $\rightarrow$ resolver $\rightarrow$ raíz $\rightarrow$ TLD $\rightarrow$ autoritativo)*
- **Consulta inversa (obsoleta) vs. Resolución inversa (*Reverse Mapping*):** La consulta inversa mapea un registro de recursos a un dominio, no se debe confundir con el reverse mapping 

---

## 4. Resolución Inversa (*Reverse Mapping*)

- **Propósito:** El proposito del reverse mapping es encontrar el nombre a partir de la direccion IP.
- **Cómo se agrupan las zonas inversas:** Las zonas inversas entonces utilizan la dirección IP utilizando tambien un dominio especial que contiene la direccion IP de todos los sistemas.
- **Dominio especial y formato:**
  - En IPv4: `in-addr.arpa` Por ejemplo: a dirección `1.2.3.4` le corresponde el nombre `4.3.2.1.in-addr.arpa`
  - En IPv6: `ip6.arpa` Por ejemplo, a la dirección `2001:db8:0::0` le corresponde el nombre `0.0.0.0.8.b.d.0.1.0.0.2.ip6.arpa`
- **Registro utilizado:** El tipo de registro que se utiliza en las resoluciones inversa es PTR, este registro sirve para asociar un nombre de maquina o un nombre de red a una dirección IP.

---

## 5. Registros de Recursos (RR) y Sintaxis BIND

| Registro | Función | Reglas / Trampas de examen |
| :---: | :--- | :--- |
| **`SOA`** | Almacena informacion administrativa para la zona y coordina actualizaciones | Contiene el MNAME (servidor DNS original) RNAME(correo electronico) + 5 parametros  |
| **`NS`** | Indica que servidores DNS tienen autoridad en la zona | Apunta al nombre de un host. **Nunca** a una IP. |
| **`A` / `AAAA`** | Traduce un dominio a una direccion IPv4 e IPv6 respectivamente | Pueden existir varios registros para un mismo nombre |
| **`MX`** | Define que servidores reciben los correos electronicos | Usan niveles de prioridad. El numero mas bajo tiene mas prioridad. |
| **`CNAME`** | Crea un alias de un nombre hacia otro | No puede usarse en el dominio raiz  |
| **`PTR`** | Traduce una IP a un servidor de nombre | Vive en las zonas inversas |

- **Los 5 números del `SOA`:**
  1. `Serial`: Numero de version de la zona
  2. `Refresh`: Tiempo en segundos que espera un servidor secundario para consultar al primario si hubo actualizaciones en el Serial.
  3. `Retry`: Tiempo en segundos que espera el servidor secundario para volver a conectarse al servidor primario si este no responde
  4. `Expire`: Tiempo maximo en segundos que el servidor secundario puede responder consultas sobre la zona si pierde contacto con el servidor primario.
  5. `Minimum` (*Negative Caching TTL*): Tiempo en segundos que otros resolvers guardan en caché una respuesta negativa.
- **`TTL`:** Indica el tiempo maximo en segundos que un servidor DNS puede guardar en su caché un registro antes de volver a preguntar a un servidor autoritativo.
- **Regla del punto final (`.`):** Marca el final absoluto de un nombre de dominio. Si se omite, se asume que es un nombre relativo y se concatena automáticamente el nombre de la zona actual.

---

## 6. Delegación y Glue Records

- **Qué significa delegar un subdominio:** Es transferir la autoridad administrativa de un subdominio a otros servidores DNS distintos del servidor autoritativo del dominio padre. Cuando el padre recibe una consulta sobre ese subdominio, no resuelve la respuesta final, sino que devuelve una **referencia** indicando los servidores `NS` encargados.
- **Glue Records:**
  - **Cuándo SÍ es obligatorio:** Cuando el nombre del servidor `NS` al que se delega pertenece **al propio subdominio delegado** (por ejemplo, `ventas.empresa.com` delegado a `ns1.ventas.empresa.com`). Sin el registro `A`/`AAAA` (glue) en la zona padre, surge una **dependencia circular**: para preguntarle a `ns1.ventas.empresa.com` se necesita su IP, pero el único autoritativo para resolver nombres dentro de `ventas.empresa.com` es ese mismo servidor.
  - **Cuándo NO sirve / NO debe ponerse:** Cuando el servidor `NS` delegado pertenece a un **dominio externo** (que no forma parte de la zona que se está describiendo, ej. `ns1.proveedor.net.`). No existe dependencia circular porque el resolver puede averiguar su IP consultando la rama correspondiente del árbol DNS; además, declarar un registro `A` para un dominio externo dentro de `db.empresa.com` es un registro fuera de zona (*out-of-zone*) que BIND ignora o rechaza.
- **Ejemplo concreto en archivo de zona (`db.empresa.com`):** Supongamos que el servidor DNS maestro es `ns1.empresa.com`.

```bind
$TTL 86400
$ORIGIN empresa.com.
@   IN  SOA ns1 admin (
            2026120401  ; Serial
            3600        ; Refresh
            900         ; Retry
            1209600     ; Expire
            300 )       ; Minimum

; Servidores autoritativos principales de empresa.com
            IN  NS  ns1
ns1         IN  A   192.0.2.10

; Caso 1: SÍ lleva Glue Record
; El NS (ns1.ventas.empresa.com) está dentro del subdominio delegado (ventas.empresa.com)
ventas      IN  NS  ns1.ventas
ns1.ventas  IN  A   192.0.2.50      ; <-- Glue Record obligatorio

; Caso 2: NO lleva Glue Record
; El NS está en un dominio externo (ojo con el punto final)
soporte     IN  NS  ns1.proveedor.net.
; NO se agrega ningún registro A para ns1.proveedor.net.
```

## 7. Vistas (Split-Horizon DNS)
- **Que son las vistas?**: Las vistas permiten mostrar a las maquinas una version distinta de la jerarquia de nombres DNS
- **Ejemplos de uso:** Le permite revelar todos los hosts a los usuarios internos pero restringir la vista externa a unos pocos servidores de confianza
- **Regla obligatoria en named.conf:** Se separan mediante view y el nombre de la vista, además de la clausula match-clients.
---
# Unidad: Firewalls (Filtrado de Paquetes e iptables)

## 1. Filtrado Stateless vs. Stateful

| Aspecto | Firewall Stateless (sin estado) | Firewall Stateful (con estado) |
| :--- | :--- | :--- |
| **Qué inspecciona** | Cada paquete de forma aislada según campos estáticos de cabecera (IP origen/destino, protocolo, puertos, flags). | Flujos de tráfico de extremo a extremo, validando la etapa y coherencia de cada conexión (ej. estado del handshake TCP). |
| **Conciencia de conexiones** | **No.** Evalúa cada paquete independientemente sin recordar tráfico previo. | **Sí.** Mantiene una tabla de estados con las sesiones activas y distingue tráfico nuevo de respuestas legítimas. |
| **Rendimiento bajo tráfico pesado** | **Más rápido.** Menor consumo de CPU y memoria al no mantener ni consultar tablas de sesiones. | **Menor rendimiento relativo.** Requiere memoria y procesamiento adicional para rastrear cada flujo activo. |
| **Nivel de seguridad / detección de conexiones no autorizadas** | **Bajo.** No detecta si un paquete entrante pertenece realmente a una conexión iniciada desde adentro. | **Alto.** Identifica y bloquea paquetes no solicitados, fuera de secuencia o falsificados que no correspondan a una sesión válida. |

### Incidencia en la seguridad

- **Escenario con Stateless (2 reglas):**
  - **Reglas:**
    1. Permitir paquetes salientes desde la red interna hacia Internet con puerto destino `80`.
    2. Permitir paquetes entrantes desde Internet con puerto origen `80` hacia la red interna (obligatoria para recibir las respuestas HTTP).
  - **Vulnerabilidad:** Como el firewall no sabe si existió una solicitud previa, un atacante externo puede enviar paquetes falsificados fijando su **puerto origen en `80`** hacia cualquier puerto de la red interna y el firewall los dejará pasar sin restricciones.
- **Escenario con Stateful (3 reglas):**
  - **Reglas:**
    1. Permitir paquetes pertenecientes a conexiones ya establecidas (`ESTABLISHED` / `RELATED`).
    2. Descartar paquetes en estado inválido (`INVALID`).
    3. Permitir únicamente conexiones salientes nuevas (`NEW`) desde la red interna hacia Internet puerto destino `80`.
  - **Por qué mitiga el ataque:** Si un atacante envía un paquete entrante falsificado con puerto origen `80`, el firewall verifica su tabla de estados; al no existir una conexión previa iniciada desde la red interna, el paquete no coincide con `ESTABLISHED` y es descartado.

---

## 2. Repaso de `iptables` (Teórico–Práctico)

- **Tablas principales:**
  - `filter`: Tabla por defecto; decide si los paquetes se aceptan o descartan.
  - `nat`: Traducción de direcciones IP y puertos de origen o destino.
- **Cadenas principales y qué tráfico atraviesa cada una:**
  - `INPUT`: Paquetes entrantes cuyo destino final es el propio host/firewall.
  - `OUTPUT`: Paquetes originados localmente por el propio firewall.
  - `FORWARD`: Paquetes en tránsito que atraviesan el firewall ruteados entre dos redes distintas.
  - `PREROUTING` / `POSTROUTING`: En tabla `nat`; `PREROUTING` modifica paquetes antes de la decisión de ruteo y `POSTROUTING` los modifica después de rutear.
- **Evaluación de reglas:** Orden secuencial de arriba hacia abajo con criterio de **primera coincidencia**. 
- **Estados de conexión (`-m state` / `conntrack`):**
  - `NEW`: Inicia una nueva conexión (ej. primer paquete `SYN` en TCP).
  - `ESTABLISHED`: Pertenece a una conexión ya establecida con intercambio previo en ambos sentidos.
  - `RELATED`: Nueva conexión asociada a una existente (ej. canal de datos en FTP o mensajes ICMP de error de una sesión activa).
  - `INVALID`: Paquete no asociable a ninguna conexión válida o con flags/encabezados incoherentes.
- **Traducción de direcciones (NAT):**
  - `SNAT` / `MASQUERADE`: Se aplican en `POSTROUTING` para reemplazar la IP origen de paquetes salientes (salida a Internet de una LAN privada). `SNAT` usa una IP pública estática; `MASQUERADE` toma dinámicamente la IP de la interfaz de salida.
  - `DNAT`: Se aplica en `PREROUTING` para reemplazar la IP (y opcionalmente el puerto) destino de paquetes entrantes y redirigirlos a un servidor interno (ej. publicar un servidor web detrás del firewall).
