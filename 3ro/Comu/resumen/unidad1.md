# Unidad 1: Introducción a las Comunicaciones

---

## 1. Conceptos Fundamentales

> **Red de computadoras:** Es un conjunto de computadoras autonomas interconectadas . Se consideran que estan interconectadas si pueden intercambiar informacion. La interconexion fisica puede realizarse a traves de medios guiados o no guiados. 

- **Red de computadoras vs. Sistema distribuido:**
  - **Sistema distribuido:** Una red de computadoras se presenta al usuario como un unico sistema.
  - **Red de computadoras:** Las maquinas exponen sus particularidades

---

## 2. Hardware de Red

> **Hardware de red:** Son las cuestiones tecnicas implicadas en el diseño e implementacion de la misma
> **Dos criterios de clasificación en los que nos enfocamos:** `Tecnologia de transmision` y `Tecnologia de escala`.

### 2.1 Tecnología de Transmisión

- **Enlaces de difusión (*Broadcast*):** Todas las maquinas comparten un unico canal.
- **Enlaces punto a punto:** Conectan pares individuales de maquinas
  

### 2.2 Escala de la Red

- **PAN (*Personal Area Network*):**
  - Permiten la comunicacion de dispositivos en el rango de una persona.
- **LAN (*Local Area Network*):**
  - Redes que operan dentro de un edificio. Pueden ser alambricas o inalambricas.
  - **VLAN (LAN Virtual):**
    - **Qué son:** Redes locales virtuales que dividen lógicamente una misma LAN física en múltiples redes independientes sin cambiar la infraestructura física.
    - **Cómo se implementan:** Mediante un **switch configurable**, donde el administrador define qué puertos pertenecen a cada VLAN.
    - **Para qué sirven:**
      - **Segmentación lógica por áreas** independientemente de la ubicación física de los equipos.
      - **Seguridad:** aísla el tráfico y los datos de cada sector.
      - **Aislar la carga:** evita que un sector que genera mucho tráfico afecte el rendimiento de otros.
      - **Contener tormentas de difusión (*broadcast storms*):** divide el dominio de broadcast para que, si una interfaz de red se avería y emite tramas de difusión sin parar, no sature toda la LAN física.
- **MAN (*Metropolitan Area Network*):**
  - Abarca el area geografica de una ciudad.
- **WAN (*Wide Area Network*):**
  - Cubren extensiones como continentes o paises
  - **Separación arquitectónica (quiénes transportan los mensajes):**
    - **Hosts:** Computadoras dedicadas a ejecutar los programas de aplicacion.
    - **Subred de comunicación:** Se encarga del transporte de mensajes entre hosts
- **Interredes (*Internetworks*):**
  - Son multiples redes individuales interconectadas, pueden utilizar tecnologías incompatibles.

---

## 3. Software de Red

### 3.1 Jerarquías de Protocolos y Capas

- **Para qué sirven las capas de red:** Las capas de red sirven para reducir complejidad y añadir abstraccion a un software de red.
- **Propósito de cada capa:** Proveen servicios definidos a su capa superior
- **Entidades pares (*peers*) e Interfaz:**
  - Qué son los pares: Las entidades pares son las capas iguales pero en distintas maquinas. 
- **Cómo se comunica realmente la capa $n$ con otra capa $n$:** Se comunican mediante un medio fisico al llegar a la ultima capa (Capa fisica).
- **Definiciones clave:**
  - **Protocolo:** Conjunto de reglas que establecen las entidades pares para establecer la comunicacion en la misma capa. 



## 4. Modelos de Referencia: OSI y TCP/IP

> **Contraste general (modelo vs. protocolos):** No se utilizan los protocolos asociados al modelo OSI pero su modelo es general y válido. En cambio, TCP/IP no es usado como modelo, pero si sus protocolos.

### 4.1 Modelo de Referencia OSI (ISO)

- **Principios para la creación de las capas (ISO):**
  - **1.** Nivel diferente de abstraccion
  - **2.** Cada capa debe realizar una funcion bien definida
  - **3.** Se eligen limites entre capas para limitar el flujo de informacion entre ellas. 
  - **4.** El numero de capas debe ser lo bastante grandes para no juntar dos funciones diferentes y lo bastante pequeño para que la arquitectura no sea compleja
  - **5.** La función de cada capa debe elegirse pensando en la definición de protocolos estandarizados internacionalmente.

- **Las 7 capas del modelo OSI** Fisica - Enlace de Datos - Red - Transporte - Sesion - Presentacion - Aplicacion

| # | Capa | Función principal y aspectos clave |
| :-: | :--- | :--- |
| **1** | **Física** | Se encarga de la transmisión de bits puros a traves de un canal de comunicacion |
| **2** | **Enlace de Datos** | Transforma un medio de transmision puro a una linea libre de errores para la capa de red. Divide datos en tramas, administra el acceso al medio. |
| **3** | **Red** | Se encarga del enrutamiento de paquetes desde el origen al destino |
| **4** | **Transporte** | Asegura que los fragmentos lleguen correctamente de extremo a extremo |
| **5** | **Sesión** | Permite a dos usuarios en distintas maquinas establecer sesiones entre ellos. Ofrecen servicios como el control de dialogo, manejo de tokens y sincronizacion. |
| **6** | **Presentación** | Se enfoca en la sintaxis y semantica la informacion transmitida |
| **7** | **Aplicación** | Provee protocolos para la comunicacion con la red |

### 4.2 Modelo de Referencia TCP/IP

- **Origen y propósito principal:** Se diseñó con el objetivo principal de conectar multiples redes de manera transparente.
- **Las 4 capas del modelo TCP/IP** : Enlace - Interred - Transporte - Aplicacion

| # | Capa | Función principal y protocolos clave |
| :-: | :--- | :--- |
| **1** | **Enlace (*Host-to-Network*)** | Esta definida como una interfaz que indica que el host debe conectarse a la red con un protocolo que le permite enviar paquetes IP |
| **2** | **Interred** | Su funcion es inyectar paquetes en cualquier red. Define un formato de paquete y un protocolo llamado IP, ademas de uno complementario llamado ICMP. |
| **3** | **Transporte** | Diseñada para permitir que entidades pares realicen una conversacion de extremo a extremo. Define TCP y UDP |
| **4** | **Aplicación** | Fusiona funcionalidades de la capa de sesion, presentacion y aplicacion del modelo OSI |

### 4.3 Comparación OSI vs. TCP/IP

- **Capas de OSI que NO existen como independientes en TCP/IP:** Presentación y Sesión.
- **Cómo gestiona TCP/IP esas funciones:** Las absorben directamente las propias **aplicaciones**.
- **Similitudes:** Ambos se organizan en capas, utilizan conmutación de paquetes y tienen capas de Red y Transporte conceptualmente similares (aunque sus capas de Aplicación abarcan servicios distintos).
- **Diferencias clave:**
  - **Servicios, interfaces y protocolos:** OSI separa con claridad estos tres conceptos (el servicio define *qué* ofrece la capa hacia arriba, la interfaz *cómo* se accede y el protocolo *cómo* se comunican los pares); TCP/IP no establece una separación explícita entre ellos.
  - **Orden de creación (modelo vs. protocolos):** El modelo OSI fue diseñado por la ISO **antes** de que existieran los protocolos para sus capas, por lo que no todos los protocolos encajan bien en él. En TCP/IP ocurrió al revés: primero existieron los **protocolos** y el modelo se definió **después** para describirlos (por eso sirve mal para modelar otras pilas de protocolos).
  - **Fortaleza práctica:** La fortaleza de OSI reside en su marco conceptual general y riguroso, mientras que la de TCP/IP está en sus protocolos ampliamente utilizados.