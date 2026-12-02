# Unidad: Capa de Transporte (UDP y TCP)

---

# Parte 1: Puertos y UDP

## 1. Puertos y Multiplexación

> **Puerto de protocolo:** Es un punto de destino lógico que está dentro de un host, el mismo permite al SO multiplexar y enrutar datos hacia aplicaciones.

- **IP vs. UDP (diferencia funcional):** IP se encarga de enrutar paquetes de host a host, en cambio, UDP de puerto a puerto dentro de un host.
- **Por qué se usan puertos en lugar de identificar procesos directamente** : Esto es porque los procesos son efimeros/dinamicos. Además, los puertos identifican servicios independientemente del SO.
- **Interacción con el sistema operativo:**
  - **Acceso síncrono a un puerto de lectura:** Si un proceso intenta leer y no hay datos en la cola, el SO bloquea su ejecución hasta que le lleguen datagramas.
  - **Cola / buffer de recepción:** Si un datagrama UDP llega a un puerto antes de que un proceso lo lea, se almacena en un buffer del puerto. Si el buffer esta lleno, el datagrama se descarta.

---

## 2. Protocolo UDP (User Datagram Protocol)

> **UDP:** Es un protoclo de transporte. Su principal funcion es añadir multiplexación por puertos al protocolo IP.

- **Características del servicio:** UDP es no fiable y sin conexión, es decir, no garantiza la entrega ni preservación de orden.
- **Fallos delegados a la capa de aplicación:** Perdida de paquetes, entrega fuera de orden.
- **LAN vs. Internet:** Una aplicación UDP mal diseñada puede funcionar en LAN pero fallar en internet, esto es porque LAN tiene baja latencia, ocultando problemas que son inevitables en internet.
- **Puerto destino cerrado:** Si el puerto de destino está cerrado, el SO descarga el datagrama y se envia a la IP origen un ICMP "Port Unreachable"

---

## 3. Encabezado UDP, Checksum y Pseudoencabezado

### Formato del encabezado UDP *(tamaño total y cantidad/tamaño de campos)*

| Campo | Tamaño | Detalles / Reglas |
| :--- | :---: | :--- |
| **Puerto Origen** | 2 bytes | No es obligatorio. Si la aplicación origen no espera respuesta el campo se rellena con ceros. |
| **Puerto Destino** | 2 bytes| | 
| **Longitud (*Length*)** | 2 bytes | Tamaño total en bytes (encabezado + datos de usuario) |
| **Checksum** | 2 bytes| Verifica la integridad del payload y del encabezado de la capa de transporte. En IPv4 es opcional calcularlo, si se decide no hacerlo, se rellena con 0x0000 |

### Checksum y Pseudoencabezado

- **Aritmética utilizada:** Se utiliza la aritmetica complemento a uno. Esto es para distinguir el checksum igual a 0 (0xFFFF) de un checksum no calculado (0x0000).
- **4 elementos que abarca el cálculo del Checksum:**
  1. Pseudoencabezado IP
  2. Encabezado UDP
  3. Datos de Usuario
  4. Padding de ceros 
- **Pseudoencabezado IPv4 (12 bytes):**
  - **Campos y tamaños:** IP Origen(32 bits), IP destino(32 bits), un byte de ceros (8 bits), Protocolo (8 bits), Longitud UDP (16 bits)
  - **Propósito:** Valida que el datagrama fue entregado a la IP correcta
  - **¿Se transmite por la red?:** No se transmite por la red, sino que se calcula virtualmente extrayendo datos del encabezado IP. 
  - **Por qué viola el principio estricto de capas:** El mecanismo de Checksum UDP viola el principio estricto de capas porque exige utilizar datos que pertenecen a la capa de red.

---

# Parte 2: TCP (Transmission Control Protocol)

## 4. Propiedades del Servicio TCP

> **Tipo de servicio:** Entrega de flujo de bytes, orientado a conexion.

- **Fallos de IP que resuelve de forma transparente:** Perdida de paquetes, corrupción de datos.
- **Las 5 propiedades del servicio de entrega fiable:**
  1. **Orientación a flujo (*Stream orientation*):** Trata a los datos como una secuencia continua y entrega a la aplicación receptora la misma secuencia de octetos que pasó la aplicación emisora.
  2. **Conexión de circuito virtual:** Ambos extremos negocian una conexion logica verificada continuamente.
  3. **Transferencia con buffer (*Buffered transfer*):** Consiste en acumular escrituras pequeñas en un buffer para enviar segmentos eficientes o dividir bloques grandes.
  4. **Flujo no estructurado (*Unstructured stream*):** Significa que no reconoce limites entre mensajes. 
  5. **Conexión Full Duplex:** Permite transmitir un flujo de datos en ambas direcciones de forma simultanea
- **Cierre Half Duplex:** Un proceso cierra el flujo de salida en su direccion y sigue recibiendo datos.
- **Interfaz con aplicaciones (API):** TCP no especifica una API exacta para ofrecer flexibilidad a los implementadores ya que TCP se integra dentro del sistema operativo y debe adaptarse a cada llamada del mismo.

---

## 5. Conexiones, Endpoints y Apertura

- **Abstracción fundamental (TCP vs. UDP):** La abstraccion fundamental de TCP es que vincula sus extremos mediante un circuito virtual, esta misma se identifica con un par de endpoints, a diferencia de UDP con su puerto individual.
- **Endpoint y definición formal de conexión (4-tupla):** Un endpoint es una tupla $\text{(Direccion IP, Puerto TCP)}$. Una conexion se define formalmente como un par de endpoints.
- **Concurrencia en servidores:** Multiples conexiones TCP concurrentes pueden compartir el mismo puerto en un servidor porque TCP asocia la conexion con el endpoint completo.
- **Formas de apertura:**
  - **Passive Open:** Un proceso le indica a su SO que acepte conexiones entrantes a un puerto.
  - **Active Open:** Un proceso le solicita a su SO iniciar una conexion hacia un endpoint remoto.

---

## 6. Confiabilidad, Ventana Deslizante y Control de Flujo

- **Confirmación Positiva con Retransmisión (`PAR`) — 3 componentes:**
  1. El receptor envia un ACK al recibir datos
  2. El emisor inicia un temporizador
  3. Si el temporizador expira antes de que llegue un ACK, el segmento se retransmite
- **Prevención de confusiones por duplicados/retrasos:** Aca entran en juego los numeros de secuencia, con ellos, el receptor puede detectar duplicados.
- **Parada y espera (*Stop-and-Wait*):** Desperdicia ancho de banda porque obliga al emisor a esperar la llegada de un ACK antes de enviar otro paquete.
- **Ventana deslizante (*Sliding Window*):**
  - **Cómo mejora el *throughput*:** Mejora el rendimiento al permitir que el emisor envie multiples paquetes dentro de la ventana antes de esperar un ACK.
  - **Unidad de operación y los 3 punteros del emisor:** Opera a nivel octeto (byte). Tiene 3 punteros, el primero (izquierdo) apunta al primer octeto enviado y no confirmado. El segundo (derecho) apunta al octeto mas alto que se puede enviar. El tercero (intero) apunta al limite de los octetos enviados y no enviados dentro de la ventana.
  - **Cantidad total de ventanas en una conexión establecida:** Existen un total de 4 ventanas. 2 para cada host. Debido a Full-Duplex.
- **Control de flujo extremo a extremo:**
  - **Anuncio de ventana (*Window Advertisement*):** En cada segmento, el recepto envia un anuncio de ventana el cual especifica cuantos octetos puede aceptar en su buffer actual.
  - **Ventana cero (*Zero Window*):** La ventana cero se anuncia cuando el receptor tiene su buffer lleno.
- **Control de Flujo vs. Control de Congestión:** El control de flujo regular que un emisor no sature el buffer de un receptor. El control de congestión regula el trafico para no saturar los routers intermedios.
- **ACKs acumulativos (*Cumulative Acknowledgements*):**
  - **Qué confirman:** Confirman el prefijo contiguo mas largo del flujo recibido sin errores.
  - **Principal desventaja ante la pérdida de un segmento:** Su principal desventaja es que si se pierde el primer segmneto, el receptor sigue pidiendo el primer octeto faltante, el emisor no recibe información de que el resto de la ventana llegó con exito.

---

## 7. Encabezado del Segmento TCP y Opciones

- **`SEQUENCE NUMBER`:** Posicion en el flujo del emisor del primer octeto de datos del segmento.
- **`ACKNOWLEDGEMENT NUMBER`:** Numero del siguiente octeto que el emisor espera recibir de direccion opuesta. 
- **`HLEN`:** Especifica la longitud del encabezado TCP. Se mide en palabras de 4 bytes.
- **Datos fuera de banda (*Out of Band* / Urgentes):** Permite notificar a la aplicación sobre señales criticas. Usa el bit URG y el campo URGENT POINTER.
- **Operación Push y bit `PSH`:** La operación PUSH se encarga de vaciar el buffer del emisor de inmediato, activa el bit PSH para que el receptor entregue los datos sin retenerlos en su buffer.
- **Opción `MSS` (*Maximum Segment Size*):** Es el tamaño maximo de carga útil que un extrema acepta recibir.

- **Pseudoencabezado TCP (12 octetos):** IP Origen(32 bits), IP Destino(32 bits), Cero(8 bits), Protocolo(8 bits) y Longitud del segmento(16 bits)

---

## 8. Retransmisión Adaptativa y Cálculo de Timeout

- **Por qué TCP necesita un timeout adaptativo (y no fijo):** En una interred, el tiempo de ida y vuelta (RTT) entre dos maquinas varía segun la ruta tomada.
- **Ambigüedad de confirmación (*Acknowledgement Ambiguity*):** 
  - **En qué consiste:** Cuando un segmento expira y se retransmite, cuando llega un ACK, el emisor no sabe si ese ACK pertenece al segmento retransmitido o al original
- **Algoritmo de Karn (3 reglas):**
  1. Se ignora los RTT de los segmentos retransmitidos
  2. Multiplicar el timeout por dos
  3. Se conserva ese timeout hasta recibir un ACK de un segmento **NO** retransmitido.
- **Estándar moderno de Timeout (Jacobson):** Calcula el timeout para una alta varianza en el retardo.
  - $\text{DIFF} = \text{Muestra - Old\_RTT}$
  - $\text{Smoothed\_RTT} = \text{Old\_RTT} + \delta \text{DIFF}$
  - $\text{DEV} = \text{Old\_DEV} + \rho(|\text{DIFF|} - \text{OLD\_DEV})$
  - $\text{Timeout} =$ $\text{Smoothed\_RTT} + \eta\text{DEV}$ con valor tipico $\eta=4$

---

## 9. Control de Congestión y Colas en Routers

- **Colapso por congestión (*Congestion Collapse*):** Condicion donde la sobrecarga de los routers aumenta el retardo. Esto hace que los hosts disparen timeouts y retransmitan segmentos haciendo que la red se paralice.
- **Gestión de colas en routers:**
  - **Tail-Drop:** Cuando la cola del router se llena se descartan todos los datagramas. Como el trafico está multiplexado, se descartan muchas conexiones TCP a la vez haciendo que todas entren en Slow-Start.

---

## 10. Establecimiento y Cierre de Conexiones

- **Saludo de tres vías (*Three-Way Handshake*):**
  1. $A \rightarrow B$: Se envia un SYN
  2. $B \rightarrow A$: Envia un ACK y SYN
  3. $A \rightarrow B$: Envia ACK
  - **2 objetivos principales:** Se confirma que ambos extremos estan listos y se acuerda el numero de secuencia.
- **Cierre abrupto (bit `RST`):** El  bit RST activado aborta la conexion de forma inmediata.


---

## 11. Síndrome de la Ventana Tonta (SWS) y Optimizaciones

> **Silly Window Syndrome (SWS):** Situacion en la que  el receptor anuncia incrementos diminutos de ventana y el emisor transmite segmentos con pocos datos. Provocando degradacion por procesamiento de CPU.

- **Heurística del lado receptor:** Cuando el buffer del receptor se llena, anuncia una ventana de tamaño 0 (Zero Window) hasta que la aplicación consuma datos.
- **Delayed Acknowledgements (ACKs retrasados):**
  - **Objetivo:** El receptor retrasa el envio de un ACK para combinar una confirmacion de datos y la actualizacion de la ventana en un solo segmento.
- **Heurística del lado emisor — Algoritmo de Nagle:**
  - **Regla de funcionamiento:** Si hay datos previos enviados sin confirmar, el emisor los acumula en el buffer de salida y no envia otro segmento hasta que se llene un MSS completo o llegue un ACK de los datos sin confirmar.

---

## 12. Comparativa Rápida: UDP vs. TCP

| Aspecto | UDP | TCP |
| :--- | :--- | :--- |
| **Tipo de servicio** | | |
| **Unidad / Abstracción** | | |
| **Tamaño de encabezado** | | |
| **Checksum en IPv4** | | |
| **Protocolo en pseudoencabezado** | | |
| **Control de flujo / congestión** | | |
| **Preserva límites de mensaje** | | |