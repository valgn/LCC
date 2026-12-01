# Unidad: Subcapa MAC y Redes de Acceso

## 1. El Problema de Asignación del Canal

> **Subcapa MAC:** Decide quien va a transmitir en un canal multiacceso

- **Otros nombres para canales de difusión:** Canales multiacceso. Se determina quien puede usar el canal.
- **Asignación estática (`FDM`):** Se divide la capacidad del canal entre N usuarios y se separan mediante guardas vacias para mitigar interferencias.
  - Cómo divide el ancho de banda: Se divide en N partes iguales (Para N usuarios)
  - Ventaja: No hay interferencia ya que cada usuario tiene un canal privado
  - Desventajas (menos de $N$ usuarios / más de $N$ usuarios): Si hay **menos** de N usuarios, se desperdicia parte del espectro total. Si hay **mas** de N usuarios, a algunos se les niega el acceso por falta de ancho de banda.
- **Modelo de asignación dinámica (supuestos clave):**
  - Tráfico independiente (y significado de $\lambda$ en $\lambda \Delta t$): 
  - Canal único: 
  - Colisiones observables (y qué es una colisión): 
  - Tiempo continuo vs. ranurado *(0, 1 o >1 tramas en una ranura)*: 
  - Con detección de portadora vs. sin detección de portadora: 

---

## 2. Protocolos de Acceso Múltiple (MAC)

### A. Protocolos de contención

- **ALOHA:** *(cómo detecta colisiones el sistema original y por qué la espera debe ser aleatoria)*
  - **ALOHA puro:** 
  - **ALOHA ranurado:** *(autor/año, regla de inicio, efecto en periodo vulnerable y capacidad)*
- **CSMA:**

| Variante | Si el canal está libre | Si el canal está ocupado | Si hay colisión / Notas |
| :--- | :--- | :--- | :--- |
| **1-persistente** | | | |
| **No persistente** | | | *(ventaja y desventaja vs. 1-persistente)* |
| **p-persistente** | *(canales ranurados)* | | |
| **CSMA/CD** | | | *(cómo detecta colisión, periodo de contención, uso clásico)* |

### B. Protocolos libres de colisiones

- **Mapa de bits:** *(cantidad de ranuras, cómo anuncia la estación $j$, orden de transmisión, problema de escalabilidad)*
- **Paso de token (Token Passing / Token Ring):** *(qué es el token, topología física, qué hace si no tiene datos, quién retira la trama)*
- **Conteo descendente binario (Binary Countdown):** *(sistema donde se usó, orden de bits, operación en el canal, regla de retiro, criterio de prioridad)*

### C. Protocolos de contención limitada

- **Cuándo conviene cada enfoque:**
  - Carga ligera: 
  - Carga alta: 
- **Contención asimétrica:** 
- **Recorrido de árbol adaptable (Adaptive Tree Walk):** *(cómo busca en el árbol, cuándo baja recursivamente y cuándo se detiene)*

### D. Problemas en LANs Inalámbricas

- **Limitación de CSMA en inalámbricas:** *(actividad cerca del emisor vs. receptor)*
- **Terminal oculta:** 
- **Terminal expuesta:** 
- **MACA:** *(sigla, autor y mecanismo central)*

---

## 3. Ethernet y Subcapa LLC

### A. Ethernet Clásica

- **Acceso al medio y codificación física:** 
- **Repetidores:** 
- **Por qué existe una longitud máxima de cable:** 
- **Trama Ethernet / IEEE 802.3:**
  - Preámbulo y `SFD` *(bytes y patrón)*: 
  - Direcciones MAC *(bits; cómo se indica multicast y broadcast)*: 
  - Campo **Tipo** (Ethernet, ej. `0x0800`) vs. **Longitud** (`802.3` + encabezado `LLC`): 
  - Datos y Relleno (`Pad`): *(tamaño mínimo de datos)*
  - Suma de verificación (`CRC`): *(bits y acción ante error)*
- **Algoritmo de retroceso exponencial binario:**
  - Fórmula tras $i$ colisiones: 
  - 1.ª colisión / 2.ª colisión: 
  - Congelamiento del intervalo: *(número de colisiones y máximo de ranuras)*
  - Abandono y reporte de fallo: *(número de colisiones)*

### B. Ethernet Conmutada (Hub vs. Switch)

| Aspecto | Hub | Switch |
| :--- | :--- | :--- |
| **Manejo de tramas / Conexión interna** | | *(mencionar backplane)* |
| **Dominios de colisión** | | |
| **¿Usa CSMA/CD?** | | *(diferenciar full-dúplex vs. half-dúplex)* |
| **Desempeño / Buffers** | | *(por qué necesita buffer)* |
| **Seguridad / Modo promiscuo** | | *(qué es modo promiscuo y qué se recomienda igual)* |

### C. Fast Ethernet y Gigabit Ethernet

- **Fast Ethernet:** *(idea básica, cambio en tiempo de bit y cableado)*
- **Gigabit Ethernet:**
  - Modo **full-dúplex** (normal): *(uso, CSMA/CD, límite de cable)*
  - Modo **half-dúplex**: *(con qué dispositivo se usa, límite de 25 m)*
  - Soluciones para extender a 200 m:
    - **Extensión de portadora:** *(tamaño, quién la aplica, eficiencia con trama mínima)*
    - **Ráfagas de trama (Frame Bursting):** 

### D. Subcapa LLC (Logical Link Control)

- **Protocolo base y función respecto a los estándares 802:** 
- **3 tipos de servicio:** 

---

## 4. LAN Inalámbricas: Wi-Fi (IEEE 802.11)

- **Modos de operación:**
  - Infraestructura *(AP y Sistema de Distribución)*: 
  - Ad hoc *(y por qué es poco popular)*: 

### Evolución de la capa física 802.11

| Estándar | Bandas | Velocidad máx. | Modulación / Novedades clave | Alcance / Notas |
| :--- | :--- | :--- | :--- | :--- |
| **802.11 Legacy** | | | *(MAC: ...)* | *(problemas)* |
| **802.11a** | | | | |
| **802.11b** | | | | |
| **802.11g** | | | | *(efecto al mezclar con b)* |
| **802.11n** | | *(teórica y típica)* | *(4 mejoras clave)* | |
| **802.11ac** | | | *(canales, MU-MIMO, ahorro energético)* | |
| **802.11ax (Wi-Fi 6 / 6E)** | | | *(enfoque principal, OFDMA)* | |
| **802.11be (Wi-Fi 7)** | | | *(canales, MLO)* | |
| **802.11bn (Wi-Fi 8)** | | | *(objetivo principal)* | |

- **MIMO:** *(técnica que aprovecha, objetivo principal y beneficio en modulación)*

### Subcapa MAC de 802.11

- **Funciones de coordinación:**
  - `DCF`: 
  - `PCF`: 
- **Detección de portadora:**
  - Física vs. Virtual (`NAV`): 
- **Intercambio `RTS` / `CTS` / `Datos` / `ACK`:** *(qué contiene RTS, qué difunde el AP, qué pasa si no llega CTS, por qué las colisiones de RTS son menos graves)*
- **Mecanismos de 802.11ax:**
  - `BSS Coloring` *(bits y función)*: 
  - Reuso Espacial (*Spatial Reuse*): 
  - `OFDMA` *(Unidades de Recursos y trama Trigger)*: 
- **Espaciados entre tramas:**
  - `SIFS`: 
  - `PIFS`: 
  - `DIFS`: 
  - `EIFS`: 

### Estructura de la trama 802.11

- **3 tipos de trama:** Datos, Control *(ejemplos)* y Gestión *(diferencia con datos)*.
- **Control de trama (2 bytes):**
  - Versión de protocolo *(bits y valor)*, Tipo *(bits)*, Subtipo *(bits y ejemplos)*: 
  - Bits `A DS` / `De DS`: 
  - `MF` (Más Fragmentos): 
  - Retransmisión: 
  - Administración de energía *(1 vs. 0; por qué los AP siempre usan 0)*: 
  - Más datos: 
  - `WEP`: 
  - `Orden (O)` *(y su costo)*: 
- **Duración:** *(dos significados posibles)*
- **Direcciones (hasta 4):** *(Dir. 1, Dir. 2 y cuándo se usa Dir. 4)*
- **Control de Secuencias:** *(función y subcampos)*
- **FCS:** *(bits y código)*

---

## 5. WPAN, Bluetooth y BLE

### Estándares WPAN (IEEE 802.15 e Infrarrojos)

| Tecnología / Estándar | Enfoque / Características principales |
| :--- | :--- |
| **802.15.1** | |
| **802.15.2** | |
| **802.15.3** | |
| **802.15.4** | *(tecnología asociada)* |
| **Infrarrojos** | *(alcance y velocidad)* |

### Bluetooth

- **General:** *(banda, dirección MAC, clases 1/2/3 según criterio, velocidad en WPAN)*
- **Topología:**
  - **Piconet:** *(maestro, esclavos activos, alcance)*
  - **Scatternet:** 
  - **Estados de bajo consumo:** Estacionado (*parked* — máximo y qué puede hacer), *Hold* y *Sniff*.
- **Pila de protocolos:**
  - Radio Física: 
  - Banda Base *(equivalente a qué subcapa)*: 
  - `LMP` (Administrador de Enlace): 
  - `L2CAP` *(tamaño máximo de paquete y 3 funciones)*: 
- **BLE (Bluetooth Low Energy):**
  - Topologías: **Broadcasting** vs. **Conexiones** *(cuándo usar cada una)*.
  - Roles: **Maestro/Central** vs. **Esclavo/Periférico**.

---

## 6. Telefonía Celular, LTE y 5G

- **Fundamentos:**
  - Reutilización de frecuencias y **Cluster**: 
  - `Uplink` (ascendente) vs. `Downlink` (descendente): 
  - **Simplex** vs. **Dúplex** *(elemento que permite dúplex)*: 
- **Arquitectura genérica y 3GPP:**
  - **Equipo de usuario (`UE`):** *(componentes `ME` + `UICC`/`USIM`)*
  - **Red de acceso:** 
  - **Red troncal:** *(funciones y sus 3 dominios: `CS`, `PS`, `IMS`)*
- **LTE (4G):**
  - **Objetivos principales:** 
  - **Arquitectura `EPS`:** *(en qué se basa; cuándo se asigna y libera la IP)*
  - **3 componentes fundamentales:** `E-UTRAN` (entidad `eNB` y su función principal), `EPC` e `IMS`.
  - **Interfaces del `eNB`:** `Uu`, `S1` y `X2`.
  - **Servicio portador radio (`Radio Bearer`):** 
  - **Acceso múltiple en downlink (`OFDMA`):**
    - Ventajas: 
    - Desventajas: 
- **5G:**
  - **Reemplazos arquitectónicos respecto a LTE:** `eNB` $\rightarrow$ `___` ; `EPC` $\rightarrow$ `___`.
  - **Mejoras clave:** *(velocidad, latencia)*
  - **Network Slicing:**