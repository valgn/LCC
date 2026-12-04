# Unidad: Subcapa MAC y Redes de Acceso

## 1. El Problema de Asignación del Canal

> **Subcapa MAC:** Decide quien va a transmitir en un canal multiacceso

- **Otros nombres para canales de difusión:** Canales multiacceso. Se determina quien puede usar el canal.
- **Asignación estática (`FDM`):** Se divide la capacidad del canal entre N usuarios y se separan mediante guardas vacias para mitigar interferencias.
  - Cómo divide el ancho de banda: Se divide en N partes iguales (Para N usuarios)
  - Ventaja: No hay interferencia ya que cada usuario tiene un canal privado
  - Desventajas (menos de $N$ usuarios / más de $N$ usuarios): Si hay **menos** de N usuarios, se desperdicia parte del espectro total. Si hay **mas** de N usuarios, a algunos se les niega el acceso por falta de ancho de banda.
- **Modelo de asignación dinámica (supuestos clave):**
  - Tráfico independiente (y significado de $\lambda$ en $\lambda \Delta t$): Una estación cuando genera una trama se bloquea y no hace nada hasta que se transmita con éxito. $\lambda$ es la tasa de llegada de tramas nuevas.
  - Canal único: Existe un solo canal, compartido por todas las estaciones para recibir y transmitir.
  - Colisiones observables (y qué es una colisión): Es un evento en donde dos o mas tramas se traslapan en el tiempo, alterando la señal resultante. Todas las estaciones pueden detectar que una colision ocurrió.
  - Tiempo continuo vs. ranurado *(0, 1 o >1 tramas en una ranura)*: En tiempo ranurado, 0 tramas significa que la ranura está inactiva, 1 que la transmision fue exitosa y >1 que hubo colisión. 
  - Con detección de portadora vs. sin detección de portadora: Los modelos con deteccion portadora saben si el canal esta ocupado antes de transmitir. Los modelos sin deteccion, transmiten sin poder verificarlo.

---

## 2. Protocolos de Acceso Múltiple (MAC)

### A. Protocolos de contención: Varios usuarios comparten un canal común.

- **ALOHA:** Detecta colisiones mediante el rebroadcast. El emisor escucha esa retransmisión para verificarlo. Si una trama resulta destruida por colisión, el emisor espera un tiempo aleatorio y la reenvia. El tiempo es aleatorio porque sino las tramas colisionarian una y otra vez.
  - **ALOHA puro:** Se usa tiempo continuo, se puede transmitir en cualquier momento. Se acepta que ocurran colisiones.
  - **ALOHA ranurado:** Divide el tiempo en ranuras, se espera al inicio de una ranura para transmitir. Se logró duplicar la capacidad del sistema ALOHA puro. Tambien reduce a la mitad el periodo vulnerable a colisiones.
- **CSMA:**

| Variante | Si el canal está libre | Si el canal está ocupado | Si hay colisión / Notas |
| :--- | :--- | :--- | :--- |
| **1-persistente** | Transmite de inmediato con probabilidad 1 | Espera que el canal se desocupe y luego transmite| Se espera una cantidad aleatoria de tiempo y se retransmite|
| **No persistente** | Transmite de inmediato. | Se espera un periodo aleatorio y repite | Ventaja: Mejor utilizacion del canal. Desventaja: Mayores retardos |
| **p-persistente** | Transmite con probabilidad p | La trata como colision, espera un tiempo aleatorio y repite |Se aplica a **canales ranurados**.| 
| **CSMA/CD** |Transmite de inmediato |Espera hasta que el canal se desocupe. | Las estaciones detectan las colisiones rapidamente y detienen la transmision de inmediato. Se usa en ethernet. La estacion detecta la colision porque escucha el canal mientras transmite |

### B. Protocolos libres de colisiones

- **Mapa de bits:**  Cada periodo de contencion tiene N ranuras. Si una estación $j$ tiene una trama para enviar, se inserta un bit 1 en la ranura $j$. Se transmite en orden numerico. **Problema de escabilidad**: 1 bit por estacion, escala mal con miles de estaciones
- **Paso de token (Token Passing / Token Ring):** Usa topología física en **anillo**. El *token* (testigo) es una trama especial que representa el permiso para transmitir; cuando una estación lo recibe, si tiene datos transmite (anexando sus datos o reemplazando el token) y si no, lo cede a la siguiente estación. Para evitar que una trama circule indefinidamente, la retira la estación emisora (al completar la vuelta) o la destinataria. **Problema de escalabilidad:** al crecer a miles de estaciones, el recorrido físico del token aumenta la sobrecarga y el retardo.
  - **Por qué se prefiere sobre CSMA en aplicaciones de tiempo real:** Aunque CSMA pueda alcanzar alta eficiencia promedio (ej. ~95% del ancho de banda), sigue siendo probabilístico y sufre colisiones con esperas aleatorias sin garantía de retardo máximo. El paso de token **elimina las colisiones** y garantiza un **retardo máximo acotado y determinista** (cada estación sabe cuánto tarda como máximo en recibir el token), condición crítica en sistemas de tiempo real.**Problema de escabilidad**: 1 bit por estacion, escala mal con miles de estaciones
- **Conteo descendente binario (Binary Countdown):**  Usa direcciones binarias combinadas con OR. Una estacion transmite su dirección como una cadena de bits, comenzando con el mas significativo. Cuando una estacion ve que en una posición de orden alto, su propio bit es 0 y el canal muestra un 1, esa estación se retira. Por lo tanto, las estaciones con direccion numerica mas alta tienen prioridad.

### C. Protocolos de contención limitada:
#####  Son protocolos que combinan bajo retardo con carga baja y alta eficiencia con carga alta.

- **Cuándo conviene cada enfoque:**
  - Carga ligera: Sistemas de contencion porque tienen bajo retardo.
  - Carga alta: Protocolos libres de colision, su eficiencia mejora cuando su carga es alta.
- **Contención asimétrica:**  Se asignan diferentes probabilidad de transmision a distintas estaciones (en vez de un p común)
- **Recorrido de árbol adaptable (Adaptive Tree Walk):**  Es un protocolo que examina un arbol binario para localizar estaciones listas para transmitir. Si hay colision, se busca recursivamente sobre sus hijos. La busqueda se detiene cuando se encuentra un nodo tiene una ranura inactiva o solo una estación transmite en ella. 

---

## 3. Ethernet y Subcapa LLC

### A. Ethernet Clásica

- **Acceso al medio y codificación física:** Resuelve el problema del multiacceso mediante contencion (CSMA/CD). Se utilizaba la codificación Manchester.
- **Repetidores:** Es un dispositivo de capa fisica, se encarga de regenerar y retransmitir las señales en ambas direcciones.
- **Por qué existe una longitud máxima de cable:** A mayor longitud de cable, mayor es el intervalo de contencion necesario para detectar colisiones.
- **Trama Ethernet / IEEE 802.3:**
  - Preámbulo y `SFD` : Consta de 8 bytes con el patron 10101010 (excepto el ultimo). El ultimo byte del preambulo, el SFD (Delimitador de Inicio de trama) termina en "11"
  - Direcciones MAC: Una direccion Ethernet consta de 48 bits. Broadcast: Direccion compuesta de 1.
  - Campo **Tipo** : El campo tipo indica el protocolo de capa superior al que debe entregarse la trama.
  - **LLC**: Se agrego para poder indicar el protocolo de capa superior, usa 8 bytes, 2 de los cuales se usan para indicar el protocolo.
  - Datos y Relleno (`Pad`): Sirve para completar el tamaño minimo cuando la porción de datos es menor a 46 bytes.
  - Suma de verificación (`CRC`): 32 bits. Si el CRC de ethernet detecta un error, la trama se descarta.
- **Algoritmo de retroceso exponencial binario:**
  - Fórmula tras $i$ colisiones: Generalizando, tras i colisiones, el tiempo de espera es entre 0 y $2^i-1$ ranuras.
  - 1.ª colisión / 2.ª colisión: Tras la primera colision, el tiempo de espera esta entre 0 y 1 ranuras. Tras la segunda colision entre 0 y $2^{2}-1$ ranuras.
  - Congelamiento del intervalo: A las 10 colisiones se congela el intervalo en un maximo $1023$ ranuras.
  - Abandono y reporte de fallo: Despues de 16 colisiones.

### B. Ethernet Conmutada (Hub vs. Switch)

| Aspecto | Hub | Switch |
| :--- | :--- | :--- |
| **Manejo de tramas / Conexión interna** | Conecta las señales entrantes entre si, como si estuvieran soldados. Al llegar una trama, se difunde por todos los puertos | El backplane conecta todos sus puertos a alta velocidad. Al llegar una trama, se envia unicamente al destino  |
| **Dominios de colisión** | Hay uno solo, compartido por todas las estaciones | Cada puerto constituye un dominio de colision individual |
| **¿Usa CSMA/CD?** | **Si**| En modo full-duplex son imposibles las colisiones. En modo half-duplex se utiliza CSMA/CD |
| **Desempeño / Buffers** | Son mas simples y economicos | No hay colisiones, se pueden enviar varias tramas por distintos puertos al mismo tiempo. Se necesita un buffer porque pueden llegar dos tramas destinadas al mismo puerto |
| **Seguridad / Modo promiscuo** | Inseguro: cualquier estación en **modo promiscuo** (recibe todas las tramas que llegan, no solo las propias) ve el tráfico ajeno. | Más seguro porque aísla el tráfico por puerto, aunque si se requiere seguridad real igualmente conviene **cifrar el tráfico**. |

### C. Fast Ethernet y Gigabit Ethernet

- **Fast Ethernet:** Mantiene formatos de Ethernet clasica pero reduce el tiempo de entrega. Utiliza par trenzado.
- **Gigabit Ethernet:**
  - Modo **full-dúplex** (normal): Se usa con un switch central conectado a otras computadoras. No se utiliza CSMA/CD 
  - Modo **half-dúplex**: Se utiliza con un hub, requiere CSMA/CD
- **Ráfagas de trama (Frame Bursting):** Permite que un emisor transmita una secuencia concatenadas de tramas en una sola transmision.

### D. Subcapa LLC (Logical Link Control)

- **Protocolo base y función respecto a los estándares 802:** HDLC
- **3 tipos de servicio:** 
  - 1) Sin conexión y sin reconocimiento.
  - 2) Con conexión.
  - 3) Con reconocimiento y sin conexión.

---
## 4. Dispositivos de Interconexión, Aprendizaje MAC y STP

### A. Hub vs. Bridge (Puente) vs. Switch vs. Router

| Dispositivo | Capa OSI | Función principal y características |
| :--- | :---: | :--- |
| **Repetidor / Hub** | **Capa 1** (Física) | Regenera y replica señales eléctricas por todos los puertos (excepto el de entrada). Un único dominio de colisión; el ancho de banda se comparte entre todos los hosts; requiere CSMA/CD. |
| **Bridge (Puente)** | **Capa 2** (Enlace — subcapa **LLC**) | Interconecta **LANs heterogéneas** (ej. Ethernet `10BaseT` con `Token Ring`), adaptando los formatos de trama. Al igual que el switch, filtra tráfico mediante tabla MAC y separa dominios de colisión, pero suele tener pocos puertos y se orienta a unir segmentos/LANs. |
| **Switch (Conmutador)** | **Capa 2** (Enlace) | Interconecta hosts o segmentos con múltiples puertos y *backplane* de alta velocidad. Aprende direcciones MAC dinámicamente, reenvía solo al puerto destino, crea un dominio de colisión independiente por puerto y usa buffers para evitar saturación. |
| **Router (Enrutador)** | **Capa 3** (Red) | Interconecta distintas redes IP, enruta paquetes por dirección lógica y es el único capaz de **fragmentar paquetes** cuando las redes conectadas tienen **distinta MTU**. |

### B. Funcionamiento interno del Switch (Aprendizaje de Tabla MAC)

Un switch recién encendido tiene su tabla MAC vacía. Para cada trama entrante realiza dos pasos: **1) Aprendizaje:** registra `(MAC origen, puerto de entrada)` en su tabla; **2) Reenvío:** si conoce el puerto de la MAC destino, reenvía solo por ese puerto (unicast); si es desconocida o es broadcast, **inunda** (*flooding*) por todos los puertos **excepto el de entrada**.

**Traza paso a paso (tabla inicialmente vacía, sin ARP):**
1. **$A$ envía una trama a $B$:** El switch aprende `A -> puerto(A)`. Como desconoce `B`, inunda la trama por todos los puertos salvo el de $A$. Los demás hosts la descartan y solo $B$ la procesa. *(Si el protocolo genera una respuesta de $B$ hacia $A$, el switch aprende `B -> puerto(B)` y envía la respuesta directamente al puerto de $A$ sin inundar).*
2. **$C$ envía una trama en difusión (broadcast):** El switch aprende `C -> puerto(C)` e inunda la trama por todos los puertos excepto el de $C$; todos los demás hosts la reciben y procesan.
3. **$D$ envía una trama a $B$:** El switch aprende `D -> puerto(D)`. Si $B$ respondió en el paso 1, el switch ya tiene `B -> puerto(B)` en su tabla y reenvía la trama **únicamente** al puerto de $B$. *(Aclaración técnica: si $B$ nunca emitió ninguna trama en el paso 1, su MAC seguiría siendo desconocida y el switch tendría que volver a inundar).*

### C. Bucles en Capa 2 y Spanning Tree Protocol (STP)

- **Escenarios que generan bucles:**
  - Conectar **dos puertos de un mismo switch** entre sí con un cable.
  - Conectar **dos LANs Ethernet mediante dos bridges o switches en paralelo** (enlaces redundantes).
- **Qué ocurre sin protección:** Aunque los enlaces paralelos aportan redundancia frente a fallos, crean un **ciclo físico** en capa 2. Como las tramas de enlace **no tienen un campo `TTL`** (a diferencia de IP), cualquier trama de difusión (como `ARP`) o unicast desconocido circula y se replica indefinidamente entre los bridges/switches, corrompiendo sus tablas MAC y provocando una **tormenta de difusión** que satura y colapsa la red.
- **Solución — `STP` (*Spanning Tree Protocol*):** Los bridges/switches detectan la presencia de enlaces redundantes y calculan automáticamente un **árbol de expansión** (subgrafo conexo sin ciclos), **desactivando/bloqueando lógicamente** los enlaces sobrantes (o anulando el puerto en caso de un puenteo accidental en un switch). Si un enlace activo se cae, STP detecta el cambio de topología y **reactiva** el enlace redundante para restaurar la conectividad.

### D. Criterio de Elección de Dispositivos (Casos típicos de examen)

- **Conectar `10BaseT` y `100BaseT` con igual MTU:** **Switch** (misma familia Ethernet y misma MTU, capa 2).
- **Conectar `10BaseT` y `100BaseT` con distinta MTU:** **Router** (capa 3), porque es necesario **fragmentar** los datagramas IP para ajustarlos a la MTU menor, algo que ningún dispositivo de capa 2 hace.
- **Conectar `10BaseT` con `Token Ring` (o dos tecnologías distintas de capa 2):** **Bridge / Puente** (capa 2, subcapa LLC), porque adapta tramas entre LANs heterogéneas.
- **Mejorar el rendimiento de una red saturada o interconectar varias redes Ethernet con mucho tráfico:** **Switch** (separa dominios de colisión, evita réplica innecesaria y aporta buffers).
  ---
## 5. Redes Inalámbricas (Nociones generales mínimas)

- **Por qué no alcanza con CSMA/CD en medios inalámbricos:** CSMA solo informa sobre la actividad cerca del transmisor, lo que se necesita saber es la actividad al rededor del receptor.
  - **Terminal oculta:** Una terminal C transmite a una terminal B y una estación A tambien. C y A no se detectan, asi C causando una colision sin saberlo.
  - **Terminal expuesta:** Una estación C detecta una transmisión de B hacia A y concluye que no puede transmitir a una estación D 
- **Idea básica de `MACA` / `CSMA/CA` (`RTS`/`CTS`):** En **MACA** (Acceso Múltiple con Prevención de Colisiones), el emisor envía una trama corta (`RTS`) para estimular al **receptor** a que este responda con una trama corta de aviso (`CTS`). Así, las estaciones cercanas al receptor la escuchan y evitan transmitir mientras dura la trama de datos grande.
- **Mapa rápido de estándares (solo referencia):**
  - `IEEE 802.11` (Wi-Fi / WLAN): Modos infraestructura (con AP) vs. ad hoc; usa CSMA/CA.
  - `IEEE 802.15` (WPAN): Corto alcance y bajo consumo (Bluetooth / Zigbee).
  - Telefonía celular (LTE / 5G): Reutilización de frecuencias por celdas agrupadas en *clusters*.