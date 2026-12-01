# Unidad: Capa de Enlace de Datos

## 1. Fundamentos y Servicios

> **Función general:** Le proporciona servicios a la capa de red. Los paquetes que recibe de la misma, los encapsula para transmitirlos. Utiliza la capa fisica para transmitir por un medio fisico

- **Propiedad tipo "alambre":** El canal entrega los bits en el orden que fueron enviados
- **Funciones principales:**
  - Interfaz con la capa de red: Recibe paquetes de ella y los encapsula
  - Encapsulamiento: Se encapsulan tramas 
  - Manejo de errores: Los detecta y si es necesario, los corrige. La capa fisica puede enviar bits cambiados a la capa de enlace.
  - Control de flujo: Regula el flujo de datos, evitando saturaciones.
- **Topologías de enlace:**
  - Punto a punto: 
  - Difusión (broadcast): 

### Tipos de servicio ofrecidos a la capa de red

| Servicio | Conexión | Confirmación | Características / Fases |
| :--- | :---: | :---: | :--- |
| **Sin conexión y sin confirmación** | No | No | La estacion origen envia tramas al destino sin que se confirme la recepcion | 
| **Sin conexión y con confirmación** | No | Sí | Se confirman individualmente la recepcion|
| **Orientado a conexión y con confirmación** | Sí | Sí | Se establece la conexion, se envian tramas, finaliza la conexion |

---

## 2. Métodos de Entramado (Framing)

| Método | Funcionamiento | Problema principal / Solución o Ventaja |
| :--- | :--- | :--- |
| **Conteo de bytes** | Un campo del encabezado especifica el número de bytes de la trama | Un erro en capa fisica puede alterar ese conteo|
| **Bytes bandera + relleno de bytes** | Cada trama inicia y finaliza con un byte bandera | La bandera puede aparecer en la trama y el receptor confundirlo con el fin de la misma, se resuelve insertando un byte ESC antes de cada bandera accidental (relleno de bytes) |
| **Bits bandera + relleno de bits** | Se utiliza 0x7E para delimitar| Elimina la limitacion de trabajar con bytes de 8 bits. Si se encuentran 5 1 seguidos, se inserta un 0 |
| **Violaciones de codificación física** | Se utilizan señales reservadas que no pueden aparecen en las tramas | No es necesario rellenar |

---

## 3. Control de Errores y Control de Flujo

- **Retroalimentación (Feedback):** Te aseguras de la entrega confiable de datos
  - `ACK`: La recibe el emisor, la trama llegó correctamente.
  - `NAK`: Algo salio mal. Debe retransmitirse la trama
  - **Temporizadores (Timers):** Se usan para manejar las posibles perdidas de tramas. Cuando el emisor envia una trama, inicia un temporizador.
- **Enfoques de control de flujo:**
  - Basado en retroalimentación: El receptor envia información para que el emisor siga enviando.
  - Basado en tasa: El protocolo incorpora un mecanismo de limitación de envio
- **Mecanismos integrados:**
  - **Ventana deslizante (Sliding Window):** Mecanismo para el control de errores y control de flujo.
  - **Parada y espera (Stop-and-Wait):** La ventana es de tamaño 1.
- **Códigos de error:**
  - **Detección:** Checksums

---

## 4. PPP y SONET

- **SONET:** Es un protocolo de capa fisica, se usa en fibra optica.
- **PPP (Point-to-Point Protocol):**
  - **Capacidades:** Deteccion de errores, soporta multiples protocolos de red. En entornos ruidosos, provee transmision confiable.
  - **3 servicios principales:**
    1. Entramado: Metodo de entramado sin ambiguedad
    2. `LCP`: Protocolo de enlace. Negocia opciones.
    3. `NCP`: 
  - **PPP vs. HDLC:** PPP utiliza relleno de bytes, HDLC relleno de bits
  - **PPP sobre SONET:** No se comprimen los datos PPP en SONET porque SONET opera a una tasa de transmision alta. La carga útil de PPP es scrambled porque SONET necesita transiciones frecuentes para la sincronización.

### Formato de trama PPP

| Campo | Valor típico / Tamaño | Función |
| :--- | :--- | :--- |
| **Bandera** |0x7E  |  |
| **Dirección** | 11111111 | Todas las estaciones aceptan la trama. Se evita asignar direcciones individuales |
| **Control** |00000011| indica una trama no numerada.|
| **Protocolo** | | Indica que clase de paquete se encuentra en la carga útil |
| **Carga útil** | 1500 bytes | |
| **Suma de verificación** | 2 y 4 bytes | |

### Máquina de estados de PPP

`Muerto` $\rightarrow$ `Establecer` $\rightarrow$ `Autentificar` $\rightarrow$ `Red` $\rightarrow$ `Abierto` $\rightarrow$ `Terminar` $\rightarrow$ `Muerto`

- **Estado 1 (MUERTO):** No hay conexion en la capa fisica.
- **Estado 2:(ESTABLECER)** Ambos extremos intercambian paquetes LCP.  
- **Estado 3:(AUTETIFICAR)** Se comprueban identidades. 
- **Estado 4:(RED)** Se envian paquetes NCP para configurar capa de red. 
- **Estado 5:(ABIERTO)** Se lleva a cabo el transporte de datos. 
- **Estado 6:(TERMINAR)** El enlace se prepara para volver al Estado 1.