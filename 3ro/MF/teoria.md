# Sistemas de particulas
> **Idea central:** En lugar de seguir a una sola particula, se estudia un conjunto de N particulas que interactuan entre si y con el exterior. El objetivo es resumir el movimiento global utilizando el **centro de masa**. 

### 1. Fuerzas aplicadas al sistema: externas vs internas.
* **Definición formal:** Dado un sistema de $N$ partículas con masas constantes $m_i$ ($i = 1, \dots, N$), la fuerza neta $\vec{F}_i$ sobre cada partícula $i$ se descompone en:
  * **Fuerzas externas ($\vec{F}_i^{\text{ext}}$):** Resultante de las fuerzas ejercidas sobre la partícula $i$ por cuerpos o agentes que **no** pertenecen al sistema.
  * **Fuerzas internas ($\vec{f}_{ij}$):** Fuerza ejercida sobre la partícula $i$ por otra partícula $j$ que **sí** pertenece al sistema ($j \neq i$; una partícula no ejerce fuerza sobre sí misma, es decir, $\vec{f}_{ii} = \vec{0}$).

* **Planteo por Segunda Ley de Newton (para cada partícula $i$ en un SRI):**
  $$\vec{F}_i^{\text{ext}} + \sum_{j \neq i} \vec{f}_{ij} = m_i \vec{a}_i$$

Desarrollando para las $N$ partículas:
  $$\vec{F}_1^{\text{ext}} + \vec{f}_{12} + \vec{f}_{13} + \dots + \vec{f}_{1N} = m_1 \vec{a}_1$$
  $$\vdots$$
  $$\vec{F}_N^{\text{ext}} + \vec{f}_{N1} + \vec{f}_{N2} + \dots + \vec{f}_{N,N-1} = m_N \vec{a}_N$$

* **Cancelación de fuerzas internas (Tercera Ley de Newton):** Al sumar miembro a miembro las $N$ ecuaciones:
  $$\sum_{i=1}^{N} \vec{F}_i^{\text{ext}} + \sum_{i=1}^{N} \sum_{j \neq i} \vec{f}_{ij} = \sum_{i=1}^{N} m_i \vec{a}_i$$

Por el principio de acción y reacción, $\vec{f}_{ij} = -\vec{f}_{ji}$ para todo par $i \neq j$. Por lo tanto, todas las fuerzas internas se cancelan de a pares ($\sum_{i=1}^{N} \sum_{j \neq i} \vec{f}_{ij} = \vec{0}$) y resulta:
  $$\sum_{i=1}^{N} \vec{F}_i^{\text{ext}} = \sum_{i=1}^{N} m_i \vec{a}_i$$


* **Condiciones de validez:**
  * Sistema de referencia inercial.
  * Masas $m_i$ constantes.
* **Conexión clave:** Esta ecuación todavía depende de las $N$ aceleraciones individuales $\vec{a}_i$. Al definir el **Centro de Masa** en el punto siguiente, el miembro derecho se colapsa en $M \vec{a}_G$, dando lugar a la **Primera Ecuación Cardinal**.

### 2. Centro de Masa $(G)$: Posicion, Velocidad y Aceleración
* **Definicion formal:** El centro de masa es un punto geometrico, cuya posición es el promedio ponderado por masa de las posiciones de todas las particulas del sistema.
* **Ecuaciones**
   * Masa total del sistema: $$M = \sum_{i=1}^{N} m_i$$
   * Vector posición del CM ($\vec{r}_G$): $$\vec{r}_G = \frac{1}{M} \sum_{i=1}^{N} m_i \vec{r}_i$$
   * Vector velocidad del CM ($\vec{v}_G$): $$\vec{v}_G = \frac{d\vec{r}_G}{dt} = \frac{1}{M} \sum_{i=1}^{N} m_i \vec{v}_i$$
   * Vector aceleración del CM ($\vec{a}_G$): $$\vec{a}_G = \frac{d\vec{v}_G}{dt} = \frac{1}{M} \sum_{i=1}^{N} m_i \vec{a}_i$$
   * Ejemplo rápido: Dos partículas sobre el eje $x$: $m_1 = 2\text{ kg}$ en $x_1 = 0\text{ m}$ y $m_2 = 6\text{ kg}$ en $x_2 = 4\text{ m}$. $$x_G = \frac{2 \cdot 0 + 6 \cdot 4}{2 + 6} = \frac{24}{8} = 3\text{ m}$$
### 3. Momento Lineal del Sistema ($\vec{P}$) y Primera Ecuación Cardinal
* **Definición formal:**
  * El **momento lineal total** (o cantidad de movimiento) del sistema es la suma vectorial de los momentos lineales de todas sus partículas.
  * La **Primera Ecuación Cardinal** establece que la resultante de las fuerzas *externas* aplicadas al sistema es igual a la derivada temporal del momento lineal total del sistema.
* **Ecuaciones:**
  $$\vec{P} = \sum_{i=1}^{N} \vec{p}_i = \sum_{i=1}^{N} m_i \vec{v}_i = M \vec{v}_G$$
  $$\sum \vec{F}^{\text{ext}} = \frac{d\vec{P}}{dt} = M \vec{a}_G$$
  * **Corolario fundamental (Conservación de $\vec{P}$):** Si $\sum \vec{F}^{\text{ext}} = \vec{0}$ (o si su componente en un eje es cero, ej. $\sum F_x^{\text{ext}} = 0$), entonces $\vec{P} = \text{cte}$ (o $P_x = \text{cte}$), lo que implica que $\vec{v}_G = \text{cte}$.

### 4. Momento Angular ($\vec{L}_O$), Torque ($\vec{\Tau}_O$) y Segunda Ecuación Cardinal
#### 1. Momento angular ($\vec{l}_O$)
* **Definición formal:** Magnitud vectorial que describe el estado de movimiento rotacional de una partícula respecto a un punto de referencia fijo llamado **polo** $O$. Se define como el producto vectorial entre el vector posición $\vec{r}$ (desde $O$ hasta la partícula) y su momento lineal $\vec{p} = m\vec{v}$.
* **Ecuación:**
  $$\vec{l}_O = \vec{r} \wedge \vec{p} = \vec{r} \wedge (m\vec{v})$$
* **Dependencia del polo:** Si cambia el punto $O$, cambia $\vec{r}$ y por lo tanto cambia $\vec{l}_O$. Una partícula moviéndose en línea recta puede tener $\vec{l}_O \neq \vec{0}$ si la recta de su velocidad no pasa por $O$.
#### 2. Momento de una fuerza o torque ($\vec{\tau}_O$ o $\vec{M}_O$)
* **Definición formal:** Magnitud vectorial que mide la capacidad de una fuerza $\vec{F}$ de producir rotación (o variar el momento angular) respecto a un polo $O$. Se define como el producto vectorial entre el vector posición $\vec{r}$ (desde $O$ hasta el punto de aplicación de la fuerza) y la fuerza $\vec{F}$.
* **Ecuación:**
  $$\vec{\tau}_O = \vec{M}_O = \vec{r} \wedge \vec{F}$$
* **Propiedad geométrica:** Su módulo es $|\vec{\tau}_O| = |\vec{r}|\,|\vec{F}|\,\operatorname{sen}\theta = d \cdot |\vec{F}|$, donde $d$ es el brazo de palanca (distancia perpendicular de $O$ a la recta de acción de $\vec{F}$). Si la recta de acción de $\vec{F}$ pasa por $O$, el torque es nulo ($\vec{\tau}_O = \vec{0}$).
  #### 3. Relación dinámica (Teorema del momento angular para una partícula)
* **Ecuación:**
  $$\sum \vec{\tau}_O = \frac{d\vec{l}_O}{dt}$$
* **Qué hace:** Es el análogo rotacional de la Segunda Ley de Newton ($\sum \vec{F} = \frac{d\vec{p}}{dt}$). Vincula el torque **neto** respecto de $O$ con la tasa de cambio del momento angular respecto del mismo polo.
* **Condiciones de validez:**
  1. Sistema de referencia inercial (SRI).
  2. El polo $O$ debe ser un **punto fijo** en ese SRI.
  3. El miembro izquierdo es el torque de la **fuerza neta** (suma de torques).
* **Conservación:** Si $\sum \vec{\tau}_O = \vec{0}$ (por ejemplo, en fuerzas centrales cuya recta de acción pasa siempre por $O$, como la gravedad), entonces $\vec{l}_O = \text{cte.}$
* **Conexión con Sistemas de Partículas:** Al sumar esta ecuación sobre $N$ partículas se obtiene la **Segunda Ecuación Cardinal** ($\sum \vec{\tau}_O^{\text{ext}} = \frac{d\vec{L}_O}{dt}$), que además amplía la validez permitiendo tomar como polo al centro de masa $G$ aunque esté acelerado.

# Bloque 1: Cinemática y Magnitudes Vectoriales

> **Idea central:** La cinemática describe el movimiento de una partícula en el espacio y el tiempo sin analizar las causas (fuerzas) que lo producen. Todo movimiento es relativo a un **sistema de referencia**.

---
### 1. Magnitudes cinemáticas fundamentales

* **Definición formal:**
  * **Vector posición ($\vec{r}(t)$):** Vector dirigido desde el origen $O$ del sistema de referencia hasta la ubicación de la partícula en el instante $t$.
  * **Desplazamiento ($\Delta\vec{r}$):** Cambio de posición entre dos instantes: $\Delta\vec{r} = \vec{r}(t_2) - \vec{r}(t_1)$. Es un vector y **no** coincide en general con la distancia recorrida (escalar medido sobre la trayectoria).
  * **Velocidad instantánea ($\vec{v}$):** Tasa de cambio temporal de la posición. Siempre es **tangente a la trayectoria** en el sentido del movimiento. Su módulo $|\vec{v}|$ es la **rapidez**.
  * **Aceleración instantánea ($\vec{a}$):** Tasa de cambio temporal del vector velocidad. Puede descomponerse en dos componentes ortogonales (intrínsecas):
    * **Tangencial ($\vec{a}_t$):** Paralela a $\vec{v}$; cambia el **módulo** (rapidez) de la velocidad.
    * **Normal o centrípeta ($\vec{a}_n$ o $\vec{a}_c$):** Perpendicular a $\vec{v}$, apuntando hacia el centro de curvatura; cambia la **dirección** de la velocidad.

* **Ecuaciones:**
  $$\vec{v}(t) = \lim_{\Delta t \to 0} \frac{\Delta\vec{r}}{\Delta t} = \frac{d\vec{r}}{dt}, \qquad \vec{a}(t) = \lim_{\Delta t \to 0} \frac{\Delta\vec{v}}{\Delta t} = \frac{d\vec{v}}{dt} = \frac{d^2\vec{r}}{dt^2}$$
  $$\vec{a} = \vec{a}_t + \vec{a}_n, \qquad a_t = \frac{d|\vec{v}|}{dt}, \qquad a_n = \frac{v^2}{R}$$
  *(donde $R$ es el radio de curvatura local de la trayectoria).*
---
### 2. Movimiento Rectilíneo Uniforme (MRU)

* **Definición formal:** Movimiento de una partícula cuya trayectoria es una línea recta y cuyo vector velocidad es constante en módulo, dirección y sentido ($\vec{a} = \vec{0}$).
* **Ecuaciones (en 1D sobre el eje $x$):**
  $$a(t) = 0, \qquad v(t) = v_0 = \text{cte.}, \qquad x(t) = x_0 + v_0 (t - t_0)$$
* **Qué hace:** Permite predecir la posición linealmente en función del tiempo. En un gráfico $x(t)$ es una recta cuya pendiente es $v_0$.
* **Condiciones de validez:** Requiere aceleración nula ($\vec{a} = \vec{0}$). No aplica si cambia la dirección aunque la rapidez sea constante.
* **Conexión:** Por la **Primera Ley de Newton**, el MRU (o el reposo, $v_0 = 0$) es el movimiento natural de toda partícula libre ($\sum \vec{F} = \vec{0}$) vista desde un sistema de referencia inercial (SRI), y también el del centro de masa de un sistema aislado ($\sum \vec{F}^{\text{ext}} = \vec{0}$).
* ---

### 3. Movimiento Rectilíneo Uniformemente Variado (MRUV)

* **Definición formal:** Movimiento en línea recta en el cual la aceleración es constante y no nula ($\vec{a} = \text{cte.} \neq \vec{0}$), colineal con la velocidad inicial (o partiendo del reposo).
* **Ecuaciones (en 1D, tomando $t_0 = 0$):**
  $$a(t) = a = \text{cte.}$$
  $$v(t) = v_0 + a t$$
  $$x(t) = x_0 + v_0 t + \frac{1}{2} a t^2$$
  $$v^2 = v_0^2 + 2a(x - x_0) \quad \text{(ecuación independiente del tiempo)}$$
* **Qué hace:** Describe variaciones lineales de la velocidad y cuadráticas de la posición. El área bajo la curva $v(t)$ es el desplazamiento $\Delta x$.
* **Condiciones de validez:**
  1. Aceleración estrictamente **constante**. Si $a$ depende de $t$ o de $x$ (como en el MAS o con resistencia del aire), estas fórmulas son **inválidas**.
  2. $\vec{a}$ paralela a $\vec{v}_0$ (si no son paralelas, el movimiento es plano/parabólico, pero cada eje cartesiano independiente sí cumple MRU o MRUV).
* **Conexión:** Surge de la Segunda Ley de Newton cuando la fuerza neta es constante ($\sum \vec{F} = \text{cte.}$). Su caso particular más común es la **caída libre** ($a = -g$ cerca de la superficie terrestre, despreciando rozamiento con el aire).

---

### 4. Movimiento Circular (MCU y MCUV)

* **Definición formal:** Movimiento plano cuya trayectoria es una circunferencia de radio $R$ constante. Se describe mediante magnitudes angulares respecto del centro: posición angular $\theta(t)$ (en radianes), velocidad angular $\omega$ y aceleración angular $\alpha$.
* **Ecuaciones de definición y vínculo angular–lineal:**
  $$\omega = \frac{d\theta}{dt}, \qquad \alpha = \frac{d\omega}{dt} = \frac{d^2\theta}{dt^2}$$
  $$s = R\theta, \qquad v = \omega R, \qquad a_t = \alpha R, \qquad a_c = \frac{v^2}{R} = \omega^2 R$$
  En forma vectorial (con origen en el centro y $\vec{\omega}$ perpendicular al plano según la regla de la mano derecha):
  $$\vec{v} = \vec{\omega} \wedge \vec{r}$$

* **Casos particulares:**
  * **MCU (Movimiento Circular Uniforme):** $\alpha = 0 \implies \omega = \text{cte.}$
    * $\theta(t) = \theta_0 + \omega t$
    * $a_t = 0$, pero **$a_c = \frac{v^2}{R} = \omega^2 R \neq 0$** (apunta siempre hacia el centro).
    * Es periódico: período $T = \frac{2\pi}{\omega}$ y frecuencia $f = \frac{1}{T} = \frac{\omega}{2\pi}$.
  * **MCUV (Movimiento Circular Uniformemente Variado):** $\alpha = \text{cte.} \neq 0$.
    * $\omega(t) = \omega_0 + \alpha t$
    * $\theta(t) = \theta_0 + \omega_0 t + \frac{1}{2}\alpha t^2$
    * $\omega^2 = \omega_0^2 + 2\alpha(\theta - \theta_0)$
    * Aceleración total: $|\vec{a}| = \sqrt{a_t^2 + a_c^2}$ (notar que $a_t$ es constante en módulo, pero $a_c = \omega(t)^2 R$ **varía** con el tiempo porque cambia $\omega$).

* **Condiciones de validez:** Radio $R$ constante y ángulos medidos en **radianes** (en grados no vale $s = R\theta$ ni $v = \omega R$).
* **Conexión:**
  * En Dinámica, la aceleración centrípeta exige una fuerza neta radial hacia el centro ($\sum F_r = m a_c$); la "fuerza centrípeta" no es una fuerza nueva, sino la resultante radial de fuerzas reales (tensión, gravedad, roce, normal).
  * La proyección de un MCU sobre un eje es un **Movimiento Armónico Simple (MAS)**.

---
### 5. Momento lineal ($\vec{p}$)

* **Definición formal:** Magnitud vectorial que cuantifica el estado de movimiento traslacional de una partícula; se define como el producto de su masa $m$ por su vector velocidad $\vec{v}$.
* **Ecuación:**
  $$\vec{p} = m\vec{v}$$
* **Qué hace:** Tiene la misma dirección y sentido que $\vec{v}$. Permite formular la Segunda Ley de Newton de forma general ($\sum \vec{F} = \frac{d\vec{p}}{dt}$), incluso si la masa varía.
* **Condiciones de validez:** La definición $\vec{p} = m\vec{v}$ vale en mecánica clásica (velocidades $v \ll c$). Su conservación ($\vec{p} = \text{cte.}$) requiere $\sum \vec{F} = \vec{0}$ en un SRI.
* **Conexión:** En Sistemas de Partículas, el momento lineal total es $\vec{P} = \sum_{i=1}^N \vec{p}_i = M\vec{v}_G$, columna vertebral de la **Primera Ecuación Cardinal**.

---
### 6. Momento angular ($\vec{l}_O$) y Torque ($\vec{\tau}_O$ o $\vec{M}_O$)

* **Definiciones formales (respecto a un polo $O$):**
  * **Momento angular ($\vec{l}_O$):** Magnitud vectorial definida como el producto vectorial entre el vector posición $\vec{r}$ (desde $O$ hasta la partícula) y su momento lineal $\vec{p}$.
  * **Momento de una fuerza o torque ($\vec{\tau}_O$ o $\vec{M}_O$):** Magnitud vectorial que mide la capacidad de una fuerza $\vec{F}$ de alterar el estado de rotación respecto de $O$. Se define como el producto vectorial entre $\vec{r}$ (desde $O$ al punto de aplicación de $\vec{F}$) y $\vec{F}$.

* **Ecuaciones:**
  $$\vec{l}_O = \vec{r} \wedge \vec{p} = \vec{r} \wedge (m\vec{v}), \qquad \vec{\tau}_O = \vec{M}_O = \vec{r} \wedge \vec{F}$$
  $$\text{Relación dinámica: } \sum \vec{\tau}_O = \frac{d\vec{l}_O}{dt}$$


