# Unidad: Capa de Red (IPv4 e IPv6)

---

# Parte 1: IPv4, ICMP y ARP

## 1. Fundamentos de IPv4

> **Capa de operación:** En el modelo de capas OSI, el protocolo IPv4 actúa en la capa de Red. En el modelo TCP/IP opera en la capa de interred.
> **Unidad básica de datos:** `Datagramas`

- **2 características principales de diseño de IP:**
  1. Se utiliza la comnutación de paquetes (Se fragmentan).
  2. Proporciona un servicio sin conexion.

---

## 2. Cabecera IPv4

- **Tamaño:** Mínimo `20` bytes *(sin opciones)* / Máximo `60` bytes (*20 fijos + 40 bytes de opciones*).
- **Campos que cambian en cada router:** El campo TTL se decrementa en uno en cada router que procesa el datagrama. El Checksum es recalculado en cada router.

| Campo | Función / Detalles clave |
| :--- | :--- |
| **`IHL`** | Internet Header Length. Indica la longitud de la cabecera en palabras de 32 bits |
| **`Total Length`** | Indica el tamaño total del datagrama (cabecera + datos) |
| **`Identification`** | Se utiliza para identificar fragmentos de un datagrama original. |
| **Flags (`DF` y `MF`)** | `DF`: Don't Fragment. Activo: Prohibe fragmentar el datagrama / `MF`: More fragments. Activo: Indica que hay mas fragmentos detrás   |
| **`Fragment Offset`** | La posicion del fragmento con respecto al inicio de los datos. Todos los fragmentos excepto el ultimo deben tener un tamaño multiplo de 8 bytes |
| **`TTL`** | Evita que los paquetes queden circulando indefinidamente en la red ante bucles de ruteo, desperdiciando ancho de banda. Si llega a 0 se envia un ICMP Tipo 11 al emisor |
| **`Protocol`** | Identifica el protocolo de capa superior que viaja en los datos |
| **`Header Checksum`** | Protege solo la cabecera (no los datos). Cada router debe recalcularlo porque el TTL cambia en cada salto. |

---

## 3. Direccionamiento IPv4 y Subnetting

- **Tamaño y representación:** Consta de 32 bits, representada en notacion decimal separadas por puntos por cada octeto.
- **Direccionamiento con clase:** 

| Clase | Rango primer octeto | Bits de NetID / Uso |
| :---: | :--- | :--- |
| **A** | 1-126 | 8 bits de NetID |
| **B** | 128-191| 16 bits de NetID|
| **C** | 192-223| 24 bits de NetID|
| **D** | 224-239| Multicast |
| **E** | 240-255| Uso reservado |

- **Direcciones especiales:**
  - `0.0.0.0`: Significa "este host". Se utiliza cuando un host no conoce su propia IP.
  - **Loopback** (`127.0.0.1` / `127.0.0.0/8`): Se refiere al propio host
  - **Host con todos `0`s** *(ej. `192.168.1.0`)*: Es la network adress. 
  - **Host con todos `1`s** *(ej. `192.168.1.255`)*: Es la direccion broadcast dirigida a esa red especifica.
  - **Broadcast limitado** (`255.255.255.255`): Difusión a todos los hosts de la red local 
- **Rangos de direcciones privadas (RFC 1918 — con CIDR):**
  - Clase A: 10.0.0.0/8
  - Clase B: 172.16.0.0/12
  - Clase C: 192.168.0.0/16
- **Subnetting:** 
  - **Concepto:** Se basa en tomar prestados bits de la porcion de hosts para identificar subredes
  - **¿Puede ser par una dirección de difusión? (Pregunta trampa):**
  - **En IPv4: No.** La dirección de broadcast es siempre la última del bloque (todos los bits de host en `1`), por lo que su bit menos significativo siempre es `1` (número **impar**), incluso al aplicar *subnetting*.
  - **En IPv6: Sí.** No existe broadcast; su función la cumplen **multicast** (y anycast), que no tienen restricción sobre el último bit (ej.: `FF02::2`, *all-routers* del enlace, es par).


---

## 4. Ruteo y Fragmentación en IPv4

- **Entrega directa vs. Entrega indirecta:**
  - **Directa:** La entrega directa en el ruteo sucede cuando el emisor y el destino tienen el mismo NetID, se utiliza el protocolo ARP.
  - **Indirecta:** Cuando el destino está en otra red se entrega el datagrama a un router intermediario.    
  - **Estructura de la tabla de ruteo (`<N, R>`):** Se almacenan pares `<Número de red, Router siguiente salto>` en vez de direcciones IP individuales para mantener tablas compactas, escalables y fáciles de actualizar.
- **Algoritmo básico de encaminamiento (dado un destino `D`):**
  1. Extraer la dirección de red de `D` aplicando la máscara correspondiente.
  2. Si coincide con alguna red física directamente conectada $\rightarrow$ **entrega directa** (resolviendo MAC con ARP).
  3. Si no, buscar una **ruta específica para el host `D`** $\rightarrow$ enviar al siguiente salto indicado.
  4. Si no, buscar una **ruta para la red `N`**. **Regla de desempate (*Longest Prefix Match*):** si `D` coincide con varias filas de la tabla, se elige siempre la de **máscara más larga**.
  5. Si no hay ruta para `N`, enviar a la **ruta por defecto** (*default gateway*).
  6. Si tampoco existe ruta por defecto $\rightarrow$ el paquete se **descarta** y se informa al origen con **ICMP Host/Network Unreachable**.
- **Fragmentación:**
  - **MTU típica de Ethernet:** `1500` bytes.
  - **Regla de múltiplos de 8 bytes:** Aplica a **todos los fragmentos excepto el último**, porque el campo `Fragment Offset` mide el desplazamiento en unidades de 8 octetos.
  - **Dónde ocurre el reensamblado:** Los routers no se encargar de reensamblar el datagrama fragmentado, el que se encarga de eso es el host destino
- **Reensamblado en routers intermedios vs. solo en destino:**
    - **En router intermedio (al salir de una red de MTU baja):**
      - *Ventajas:* detecta antes la pérdida de un fragmento y aprovecha mejor la MTU más grande de las redes siguientes.
      - *Desventajas:* exige memoria, CPU y buffers en los routers (más retardo y congestión) y **obliga a que todos los fragmentos pasen por el mismo router**, impidiendo el ruteo independiente por caminos distintos.
    - **Solo en el destino (alternativa usada en la práctica):**
      - *Ventajas:* los fragmentos pueden viajar por rutas independientes y los routers intermedios no mantienen estado ni reensamblan.
      - *Desventajas:* fragmentos pequeños atraviesan redes posteriores de MTU mayor desaprovechando ancho de banda, y perder **un solo fragmento** invalida el datagrama completo.
  - **Ejemplo práctico:** Datagrama de `4000` bytes (cabecera 20 B) sobre MTU `1500` $\rightarrow$ cantidad de fragmentos y tamaño de cada uno: Se dividen en 3 fragmentos: `1500` + `1500`+`1040`. Los dos primeros fragmentos llevan 1480 bytes de datos + 20 bytes de cabecera
- **Path MTU Discovery en IPv4:** En el proceso de Path MTU Discovery si un router recibe un paquete mayor a su MTU pero con el bit DF (Don't Fragment activado) el router envia al emisor un ICMP "Fragmention Needed" especificando su MTU.
- **MTU óptimo:**
  - Muy pequeño $\rightarrow$ alto *overhead* de cabeceras (desperdicio de ancho de banda).
  - Muy grande $\rightarrow$ un solo paquete ocupa demasiado el enlace, reduciendo concurrencia y generando congestión.
  - **Óptimo:** el tamaño más grande posible tal que el datagrama recorra todo el camino origen–destino **sin requerir fragmentación**.

---

## 5. ICMP (IPv4) y ARP

### ICMP
- **Función principal:** Es un protocolo que permite que routers y hosts envien mensajes de error y control a otros dispositivos. No corrige el error, sino que lo reporta.
- **Encapsulación:** Los mensajes ICMP viajan encapsulados en los datos de un datagrama IP.

| Tipo (y Código) | Nombre / Significado | Uso / Ejemplo |
| :---: | :--- | :--- |
| **Tipo 0 / Tipo 8** |`Tipo 8` = Solicitud de eco (Echo Request) / `Tipo 0` = Respuesta de eco (Echo Reply).| *comando `ping`* |
| **Tipo 3** | Destino Inaccecible | |
| **Tipo 4** | Source Quench | Solicita al origen que disminuya la tasa de envio |
| **Tipo 5** | Redirect | El router avisa al emisor que hay una ruta mas corta  |
| **Tipo 11** | Tiempo excedido | El TTL llegó a 0 |
| **Tipo 13 / Tipo 14** | Timestamp Request / Timestamp Reply | Se utilizan para meidr el retardo entre dos hosts |

- **Funcionamiento de `traceroute`:** Envia datagramas `UDP` con `TTL`creciente a puertos improbables. Cada router que agota el `TTL` responde con ICMP Tipo 11 y el destino final responde con ICMP Tipo 3.
- **ICMP Redirect (Tipo 5) en detalle (muy tomado en final):**
  - **Cómo funciona:** Cuando un router detecta que un host eligió una ruta subóptima, **igualmente reenvía el datagrama** a destino y le envía un `ICMP Redirect` al host para que actualice su tabla de ruteo. Permite que un host arranque conociendo solo un router por defecto.
  - **Alcance:** Solo se envía **de router a host**, nunca entre routers.
  - **Por qué solo sirve en el primer salto:** Si el router y el host origen están en redes distintas, el router no conoce qué routers de salida son vecinos locales del host, y la tabla del host solo puede apuntar a gateways de su propia red local.
  - **Por qué no se usa en un enlace punto a punto:** Solo hay dos extremos y un único camino posible; no existen routers alternativos hacia los cuales redirigir.

### ARP
- **Propósito:** Mapea dinamicamente direcciones IP a direcciones fisicas (MAC) dentro de la misma red local. 
- **Encapsulación:** El mensaje ARP viaja encapsulado en la trama de capa de enlace.
- **Tipo de transmisión:** `ARP Request` utiliza broadcast, la respuesta `ARP Reply` se envia en unicast
- **Caché ARP:** Cada Host tiene una cache ARP y ahi se guarda el mapeo IP-MAC.
- **Sin respuesta ARP:** Si no se obtuvo respuesta a la solicitud ARP la trama de enlace no se puede construir y el paquete se descarta.
- **Cómo se obtiene la MAC en Ethernet para entrega directa:** Se verifica con la máscara que el destino está en la misma red $\rightarrow$ se consulta la caché ARP $\rightarrow$ si no figura, se envía un `ARP Request` en **broadcast** preguntando por la IP destino $\rightarrow$ el host dueño responde con `ARP Reply` en **unicast** indicando su MAC $\rightarrow$ se almacena en caché y se encapsula el datagrama en la trama Ethernet.
- **¿Puede ARP funcionar con otros protocolos de capa 3 además de IP?** **Sí**, la cabecera ARP posee campos que parametrizan el tipo y tamaño de la dirección de red, por lo que basta con indicar otro protocolo y longitud de dirección. *(En IPv6 no se usa ARP porque fue reemplazado por Neighbor Discovery sobre ICMPv6).*

---

# Parte 2: IPv6, ICMPv6, QoS y Transición

## 6. Motivación, Historia y Objetivos de IPv6

- **Por qué se desarrolló:** Se desarrolló principalmente por el agotamiento de direcciones IPv4
- **Objetivos de diseño:** 
    - Datagramas eficientes
    - Mas direcciones
    - Fragmentacion Origen-Destino

---

## 7. Cabecera Base IPv6 y Cabeceras de Extensión

### Cabecera base *(tamaño fijo: `40` bytes)*
- **Los 8 campos:** `Version`, `Traffic Class`, `Flow Label`, `Payload Length`, `Next Header`, `Hop Limit`, `Source Address`, `Destination Address`
- **Cambios respecto a IPv4:** 
  - **Campos eliminados:** `IHL`, `Identification`, `Flags`, `Header Checksum`, `Options`. El campo `Header Checksum` se eliminó porque la deteccion de errores a nivel bit se realiza en la capa de enlace. El campo `IHL` se eliminó porque la cabecera tiene tamaño fijo de 40 bytes 
  - **Reemplazos directos:**
    - `Total Length` $\rightarrow$ `Payload Length` Solo indica la longitud de los datos.
    - `TTL` $\rightarrow$ `HopLimit` Limite de saltos
    - `Protocol` $\rightarrow$ `Next Header` Indica el siguiente encabezado o protocolo de capa superior.

### Cabeceras de extensión
- **Cuáles procesan los routers intermedios:** Los routers solo procesan Hop-By-Hop y Routing. El resto se procesa en el destino
- **Orden obligatorio (cada una aparece una sola vez):**  
  `Hop-by-Hop` $\rightarrow$ `Destination (1)` $\rightarrow$ `Routing   ` $\rightarrow$ `Fragment ` $\rightarrow$ `Authentication ` $\rightarrow$ `ESP ` $\rightarrow$ `Destination ` $\rightarrow$ *protocolo superior*
- **Detalles por cabecera:**
  - **Hop-by-Hop (`NH = 0`):** La procesan todos los routers.
  - **Routing Header (`NH = 43`):** Define una ruta predefinida. Cada router listado reemplaza la direccion destino con la siguiente de la lista y decrementa `Segments Left`. Tiene problemas de seguridad
  - **Fragmentación (`NH = 44`):** Contiene Fragments Offset, More fragments e identificación del datagrama original.

### Fragmentación y PMTUD en IPv6
- **Dónde se fragmenta en IPv6:** La fragmentación se realiza en el origen. Por eso se requiere PMTUD
- **MTU mínima obligatoria:** `1280` bytes.
- **PMTUD (RFC 1981):** Es el mecanismo para descubrir la MTU mas grande del camino completo. Es obligatorio en todos los nodos IPv6.
- **Pasos del PMTUD:**
    - 1) Enviar con la MTU del propio enlace.
    - 2) Si llega ICMP `Packet Too Big` reenviar con esa MTU
    - 3) Repetir hasta recibir respuesta. La ultima MTU es la del camino

---

## 8. Direccionamiento IPv6

- **Notación y reglas de compresión:** Se escriben 8 campos de 16 bits en hexadecimal separados por `:`, se omiten los ceros a izquierda y solo puede haber un bloque de ceros omitidos con `::`
- **Asignación:** Se le asignan direcciones IPv6 a interfaces. Asi, una interfaz puede tener multiples direcciones de distinto tipo.
- **3 tipos de direcciones:** Unicast, Anycast y Multicast (No existe el broadcast, lo reemplaza el Multicast).
- **Alcances (*Scopes*):** `Link-Local` es solo el enlace. ``Unique-Local`` es la organizacion y `Global` internet

### Prefijos y direcciones clave

| Tipo / Nombre | Prefijo / Dirección | Características y uso |
| :--- | :--- | :--- |  
| **No especificada (*Unspecified*)** | `::/128` | *(uso como origen al inicializar)* |
| **Loopback** | `::1/128`| *(ej. `ping6`)* |
| **Link-Local** | `FE80::`| Son solo validas en el enlace. JAMAS se rutean. Se usan para `Neighbor Discovery` |
| **Unique-Local** | `FC00::/7` y `FD00::/7` | Ruteables solo adentro del sitio y no en Internet Global. Permiten comunicacion interna sin depender de ISP |
| **Unicast Global** | `2000::/3` | `001` + prefijo global de 45 bits + `SubnetID` 16 bits + `InterfaceID` de 64 bits |
| **Multicast** | `FF00::/8`| |


- **Interface ID (`IID`):** Son 64 bits que identifican una interfaz dentro de una subred.
- **Anycast:** Son un grupo de interfaces con direccion Unicast.
- **Multicast:** 
  - **Formato (128 bits):** `FF` + Flags (`T` y `P`) + Scope (`1`, `2`, `5`, `E`) + Group ID (112 bits).
  - **Grupos conocidos:** `FF02::1`, `FF02::2`, `FF02::5`, `FF02::9`, `FF02::1:2`.
  - **Dirección *Solicited-Node*:** Se construye como `FF02::1:FF/104` + los ultimos 24 bits de `InterfaceID`
---

## 9. ICMPv6, Neighbor Discovery y Autoconfiguración

- **ICMPv6 (RFC 4443):** Es un protocolo de diagnostico de errores. Es obligatorio en todos los nodos y se identifica con un `Next Header = 58`
- **Neighbor Discovery (RFC 4861):**
  - **7 funciones que cubre:** a) MAC de vecinos. b) encuentra routers. c)prefijos y datos de configuración. d) DAD. e) accesibilidad de routers. f) redirect. g) autoconfiguracion.
  - **Descubrimiento de MAC (reemplazo de ARP):** El host envia `Neighbor Solicitation` al multicast del vecino; el vecino responde con `Neighbor Advertisement` con su MAC.
- **Autoconfiguración:**
  - **Stateful vs. Stateless (RFC 4862):** **Stateless:** El host genera sus propias direcciones a partir de los prefijos anunciados en los `Router Advertisement` + su `MAC`. **Stateful:** DHCPv6 asigna.
  - **5 pasos de la autoconfiguración IPv6:**
    1. Se genera una link-local `FE80::/64 + IID`
    2. Se une a solicited-node y all-nodes
    3. `DAD` verifica unicidad
    4. Envia `Router Solicitation` a all-routers
    5. Recibe `Router Advertisement` con prefijos y su forma global
  - **DAD (*Duplicate Address Detection*):** Verifica la unicidad de una direccion.
- **Similitudes y diferencias: ARP (IPv4) vs. Neighbor Discovery (IPv6):**
  - **Similitud:** Ambos resuelven la dirección física (MAC) de un nodo de la misma red local a partir de su dirección IP.
  - **Diferencias:**
    - **Difusión vs. Multicast:** ARP usa **broadcast** (todos los hosts de la LAN lo procesan); ND usa **multicast *solicited-node***, alcanzando selectivamente al nodo destino.
    - **Integración:** ARP es un protocolo aparte en capa 2; ND opera sobre **ICMPv6** (capa 3) y unifica lo que en IPv4 hacían ARP, ICMP Router Discovery e ICMP Redirect.
    - **Funciones adicionales:** ND detecta la inalcanzabilidad de vecinos y habilita la **autoconfiguración** stateless, funcionalidades ausentes en ARP.
- **Nota de examen (host IPv6 recién conectado a una LAN hasta salir a Internet):** Se responde uniendo los **5 pasos de autoconfiguración** (`link-local` $\rightarrow$ suscripción a *all-nodes* y *solicited-node* $\rightarrow$ `DAD` vía `NS`/`NA` $\rightarrow$ `RS` a `FF02::2` (all routers) $\rightarrow$ recibe `RA` con prefijo global, gateway por defecto y MTU)

---

## 10. Calidad de Servicio (QoS)

- **Campos de QoS en cabecera IPv6:**
  - **`Traffic Class` (8 bits):** `DSCP` *(bits y división)* + `ECN` *(bits y función)*.
  - **`Flow Label` (20 bits):** Identifica flujos de un origen a un destino que requiere QoS particular
- **Modelos de QoS:**
  - **Best Effort:** Todos los paquetes se tratan igual, sin garantias de ancho de banda.
  - **IntServ:** Reserva recursos. Complejo y no escalable
  - **DiffServ (RFC 2474):** Marcado de paquetes segun clase.


## 11. Mecanismos de Transición IPv4–IPv6 (RFC 1933)

- **Doble pila (*Dual Stack*):** El dispositivo soporta IPv4 e IPv6 simultaneamente; exige configurar DNS, routing para ambos protocolos
- **Tunelización (IPv6 sobre IPv4)** 
- **Traducción (RFC 4966):** Permite la comunicacion entre nodos IPv6 IPv4 puros.

---

## 12. Comparativa Rápida: IPv4 vs. IPv6

| Aspecto | IPv4 | IPv6 |
| :--- | :--- | :--- |
| **Tamaño de dirección** | 32 bits  | 128 bits  |
| **Cabecera base** | Variable: 20 bytes mínimo hasta 60 bytes (con opciones). | Fija: 40 bytes (las opciones van en cabeceras de extensión). |
| **Checksum en cabecera** | **Sí.** Protege solo la cabecera y se recalcula en cada router (por el cambio de `TTL`). | **No.** Eliminado; la detección de errores se delega a la capa de enlace y transporte. |
| **Fragmentación** | En el origen y en los routers intermedios (reensamblado solo en destino). | Solo en el **origen** mediante cabecera de extensión; los routers no fragmentan (requiere `PMTUD`). |
| **MTU mínima** | 68 bytes (576 bytes de datagrama mínimo para reensamblado). | 1280 bytes obligatorios. |
| **Broadcast** | **Sí** (dirigido y limitado `255.255.255.255`). | **No existe.** Reemplazado por **Multicast** (y en parte **Anycast**). |
| **Resolución de MAC** | **ARP** (solicitud en broadcast, respuesta en unicast). | **Neighbor Discovery** sobre **ICMPv6** (`NS`/`NA` usando multicast *solicited-node*). |
| **Configuración automática** | Manual o **DHCP** (*stateful*). | **Stateless** (`SLAAC` vía `RS`/`RA` + `DAD`) o **Stateful** (**DHCPv6**). |