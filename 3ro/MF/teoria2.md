# Bloque 2: Dinámica de una Partícula
> **Idea central:** La dinámica estudia las **causas** del movimiento vinculando las interacciones (fuerzas) con la aceleración mediante las Leyes de Newton. Gravitación, caída libre, equilibrio y MAS no son temas aislados: son casos particulares de la Segunda Ley según qué fuerza actúe.
---

### 1. Fuerza y Diagrama de Cuerpo Libre (DCL)
* **Definición formal:**
  * **Fuerza ($\vec{F}$):** Magnitud vectorial que modela la interacción entre **dos cuerpos distintos** (de contacto o a distancia). El efecto de varias fuerzas simultáneas sobre una partícula equivale al de una única fuerza neta $\vec{F}_{\text{neta}} = \sum \vec{F}_i$.
  * **Diagrama de Cuerpo Libre (DCL):** Representación gráfica en la que se aísla conceptualmente la partícula (o cuerpo) de interés y se dibujan **únicamente todas las fuerzas externas ejercidas sobre ella** por otros cuerpos.
* **Fuerzas usuales en el programa:**
  * **Peso ($\vec{P} = m\vec{g}$):** Atracción gravitatoria ejercida por la Tierra cerca de su superficie.
  * **Normal ($\vec{N}$):** Fuerza de contacto perpendicular a la superficie de apoyo que impide la interpenetración.
  * **Tensión ($\vec{T}$):** Fuerza ejercida por una cuerda/hilo tenso (siempre tira, nunca empuja; en cuerdas ideales sin masa ni roce en poleas, su módulo es uniforme).
  * **Elástica / Ley de Hooke ($\vec{F}_e = -k\,\Delta\vec{x}$):** Fuerza restauradora ejercida por un resorte ideal de constante $k$ proporcional a su deformación $\Delta\vec{x}$.
  * **Roce ($\vec{f}_r$):** Componente de la fuerza de contacto tangente a la superficie que se opone al deslizamiento relativo (estático: $f_s \le \mu_s N$; cinético: $f_k = \mu_k N$).

---
### 2. Leyes de Newton

#### Primera Ley (Principio de Inercia)
* **Enunciado formal:** Existen sistemas de referencia, llamados **sistemas de referencia inerciales (SRI)**, respecto de los cuales toda partícula sobre la que no actúan fuerzas (o cuya fuerza neta es nula, $\sum \vec{F} = \vec{0}$) permanece en reposo o en Movimiento Rectilíneo Uniforme ($\vec{v} = \text{cte.}$).
* **Rol conceptual:** Define el concepto de **SRI** (marco de validez de la mecánica newtoniana). No es un caso particular de la Segunda Ley.

#### Segunda Ley (Ecuación Fundamental de la Dinámica)
* **Enunciado formal:** En un SRI, la tasa de cambio temporal del momento lineal de una partícula es igual a la fuerza neta que actúa sobre ella.
* **Ecuaciones:**
  $$\sum \vec{F} = \frac{d\vec{p}}{dt}$$
  Si la masa $m$ es constante:
  $$\sum \vec{F} = m\vec{a}$$
* **Qué hace:** Vincula la dinámica ($\sum \vec{F}$) con la cinemática ($\vec{a}$). Define la **masa inercial** $m$ como la medida escalar de la resistencia de un cuerpo a cambiar su estado de movimiento.
* **Condiciones de validez:**
  1. Estrictamente válida solo en un **SRI** (en sistemas no inerciales aparecen fuerzas ficticias/inerciales).
  2. La forma $\sum \vec{F} = m\vec{a}$ requiere **masa constante**.
#### Tercera Ley (Principio de Acción y Reacción)
* **Enunciado formal:** Si un cuerpo $A$ ejerce una fuerza $\vec{F}_{BA}$ sobre un cuerpo $B$, entonces simultáneamente $B$ ejerce sobre $A$ una fuerza $\vec{F}_{AB}$ de igual módulo, igual dirección y sentido opuesto.
  $$\vec{F}_{AB} = -\vec{F}_{BA}$$
* **Versión fuerte (central):** Además de opuestas, ambas fuerzas actúan sobre la **misma recta de acción** (la que une ambas partículas).
* **Propiedad crítica:** Las fuerzas de un par acción–reacción actúan sobre **cuerpos diferentes**, por lo que **nunca se cancelan** al estudiar una partícula aislada.
* **Conexión con Sistemas de Partículas:** La versión débil elimina las fuerzas internas en la **1.ª Ecuación Cardinal**; la versión fuerte elimina los torques internos en la **2.ª Ecuación Cardinal**.
---
### 3. Ley de Gravitación Universal y Caída Libre

#### Ley de Gravitación Universal
* **Definición formal:** Dos partículas de masas $m_1$ y $m_2$ separadas por una distancia $r$ se atraen mutuamente con una fuerza central (a lo largo de la recta que las une) directamente proporcional al producto de sus masas e inversamente proporcional al cuadrado de la distancia que las separa.
* **Ecuación:**
  $$\vec{F}_{12} = -G \frac{m_1 m_2}{r^2} \hat{r}_{21}, \qquad |\vec{F}| = G \frac{m_1 m_2}{r^2}$$
  *(donde $G \approx 6.674 \times 10^{-11}\,\text{N}\cdot\text{m}^2/\text{kg}^2$ es la constante de gravitación universal y $\hat{r}_{21}$ es el versor que apunta de $m_2$ hacia $m_1$; el signo menos indica atracción).*
---

#### Caída libre (caso particular local)
* **Definición formal:** Movimiento de una partícula bajo la acción **exclusiva** de la fuerza gravitatoria (se desprecia el rozamiento con el aire), cerca de la superficie terrestre ($r \approx R_T$, altura $h \ll R_T$).
* **Conexión con Gravitación y 2.ª Ley:**
  $$|\vec{P}| = G\frac{M_T m}{R_T^2} = m g \quad \text{con } g = \frac{G M_T}{R_T^2} \approx 9.8\,\text{m/s}^2$$
  Aplicando la Segunda Ley de Newton ($\sum \vec{F} = \vec{P}$):
  $$m_{\text{grav}} \vec{g} = m_{\text{iner}} \vec{a} \implies \vec{a} = \vec{g} = \text{cte.}$$
* **Significado físico:** La aceleración es independiente de la masa del cuerpo debido a la igualdad entre masa inercial y masa gravitatoria. Como $\vec{a} = \vec{g}$ es constante, si $\vec{v}_0$ es vertical (o nula) es un **MRUV**; si $\vec{v}_0$ tiene componente horizontal, es un **tiro parabólico**.

---
### 5. Movimiento Armónico Simple (MAS)

* **Definición formal:** Movimiento oscilatorio periódico en una dimensión producido por una **fuerza restauradora lineal**, es decir, proporcional al desplazamiento $x$ respecto de la posición de equilibrio ($x = 0$) y dirigida siempre hacia ella.
* **Ecuación dinámica y ecuación diferencial (ejemplo masa–resorte ideal):**
  $$F_x = -kx \implies m\frac{d^2x}{dt^2} = -kx \implies \frac{d^2x}{dt^2} + \omega^2 x = 0$$
  donde $\omega$ es la **frecuencia angular natural** del sistema:
  $$\omega = \sqrt{\frac{k}{m}} \quad [\text{rad/s}]$$
* **Soluciones cinemáticas:**
  $$x(t) = A\cos(\omega t + \phi)$$
  $$v(t) = \frac{dx}{dt} = -A\omega\operatorname{sen}(\omega t + \phi)$$
  $$a(t) = \frac{dv}{dt} = -A\omega^2\cos(\omega t + \phi) = -\omega^2 x(t)$$
  * $A$: amplitud (desplazamiento máximo, depende de las condiciones iniciales $x_0, v_0$).
  * $\phi$: fase inicial (en radianes, depende de $x_0, v_0$).
  * Período y frecuencia:
    $$T = \frac{2\pi}{\omega} = 2\pi\sqrt{\frac{m}{k}}, \qquad f = \frac{1}{T} = \frac{\omega}{2\pi}$$
* **Qué hace / comportamiento en puntos clave:**
  * En los **extremos** ($x = \pm A$): $v = 0$ y la aceleración es máxima en módulo ($|a|_{\text{máx}} = \omega^2 A$), apuntando hacia el centro.
  * En el **equilibrio** ($x = 0$): $a = 0$ ($F = 0$) y la rapidez es máxima ($|v|_{\text{máx}} = \omega A$).
  * **Isocronismo:** El período $T$ y la frecuencia $\omega$ **no dependen de la amplitud $A$**, solo de los parámetros físicos del sistema ($m$ y $k$).
* **Condiciones de validez:**
  1. Ausencia de fuerzas disipativas (sin roce ni amortiguamiento).
  2. Fuerza estrictamente lineal ($F = -kx$). Para un resorte implica no superar el límite elástico; para un péndulo simple solo vale como aproximación de **ángulos pequeños** ($\operatorname{sen}\theta \approx \theta$, donde $\omega = \sqrt{g/L}$).
  3. **No** pueden usarse fórmulas de MRUV porque $a(t)$ varía continuamente con $x(t)$.
* **Conexión:**
  * Cinemáticamente, el MAS es la proyección de un MCU de radio $A$ y velocidad angular $\omega$ sobre un diámetro.
  * Energéticamente (Bloque 3), la fuerza $F = -kx$ es conservativa y da origen a la energía potencial elástica $U_e = \frac{1}{2}kx^2$, con intercambio continuo entre $E_c$ y $U_e$ a $E_m = \frac{1}{2}kA^2 = \text{cte.}$

---
# Bloque 3: Trabajo y Energía
> **Idea central:** El enfoque energético es una reformulación **escalar** de la Segunda Ley de Newton (obtenida al integrarla respecto de la posición en lugar del tiempo). Permite relacionar estados inicial y final (posiciones y rapideces) sin necesidad de conocer el tiempo ni resolver la ecuación de movimiento instante a instante.
---

### 1. Trabajo de una fuerza ($W$) y Trabajo total ($W_{\text{total}}$)

* **Definición formal:** Magnitud **escalar** que cuantifica la transferencia de energía hacia o desde una partícula debido a la acción de una fuerza $\vec{F}$ a lo largo de un desplazamiento sobre una trayectoria $C$ desde un punto $A$ hasta un punto $B$.
* **Ecuaciones:**
  * Caso general (fuerza variable o trayectoria curva):
    $$W_{A \to B} = \int_{A}^{B} \vec{F} \cdot d\vec{r}$$
  * Caso particular (fuerza constante $\vec{F}$ en trayectoria rectilínea con desplazamiento $\Delta\vec{r}$):
    $$W = \vec{F} \cdot \Delta\vec{r} = |\vec{F}|\,|\Delta\vec{r}|\,\cos\theta$$
    *(donde $\theta$ es el ángulo entre $\vec{F}$ y $\Delta\vec{r}$).*
  * **Trabajo total (o neto):** Suma algebraica de los trabajos de todas las fuerzas que actúan sobre la partícula, equivalente al trabajo de la fuerza neta $\vec{F}_{\text{neta}} = \sum \vec{F}_i$:
    $$W_{\text{total}} = \sum_{i} W_i = \int_{A}^{B} \left(\sum_{i} \vec{F}_i\right) \cdot d\vec{r}$$
* **Significado del signo:**
  * $W > 0$ ($\theta < 90^\circ$): la fuerza favorece el desplazamiento (entrega energía).
  * $W < 0$ ($\theta > 90^\circ$): la fuerza se opone al desplazamiento (extrae energía).
  * $W = 0$ ($\theta = 90^\circ$ o $\Delta\vec{r} = \vec{0}$): la fuerza no transfiere energía (ej.: fuerza centrípeta, normal en superficie fija).

* **Unidad (SI):** Joule ($1\,\text{J} = 1\,\text{N}\cdot\text{m}$).
 ---

### 2. Energía cinética ($E_c$) y Teorema del Trabajo y la Energía Cinética

* **Definición formal:**
  * **Energía cinética ($E_c$):** Magnitud escalar, siempre no negativa ($E_c \ge 0$), asociada al estado de movimiento traslacional de una partícula de masa $m$ y rapidez $v$.
  * **Teorema del Trabajo y la Energía Cinética:** El trabajo total realizado por la fuerza neta sobre una partícula entre dos estados $A$ y $B$ es igual a la variación de su energía cinética.
* **Ecuaciones:**
  $$E_c = \frac{1}{2} m v^2$$
  $$W_{\text{total}} = \Delta E_c = E_{c,B} - E_{c,A} = \frac{1}{2} m v_B^2 - \frac{1}{2} m v_A^2$$
* **Qué hace:** Conecta directamente la dinámica (fuerzas a través de $W_{\text{total}}$) con la cinemática (rapideces inicial y final). Surge de integrar $\sum \vec{F} = m\frac{d\vec{v}}{dt}$ en producto escalar con $d\vec{r} = \vec{v}\,dt$.
* **Vale siempre**, sin importar si las fuerzas son conservativas o no conservativas, constantes o variables.
* **Conexión:** Es el teorema maestro del bloque; al separar $W_{\text{total}} = W_c + W_{\text{nc}}$ se deduce la conservación de la energía mecánica.

---
### 3. Trabajo del peso y Trabajo de la fuerza elástica

* **Trabajo del peso ($\vec{P} = -mg\hat{j}$, eje $y$ vertical hacia arriba):**
  $$W_P = -mg\,\Delta y$$
  * Solo depende de las alturas inicial y final ($y_A, y_B$), **no** de la forma de la trayectoria (rampa recta, curva, caída vertical).
  * Si el cuerpo baja ($\Delta y < 0$), $W_P > 0$; si sube ($\Delta y > 0$), $W_P < 0$.
* **Trabajo de la fuerza elástica ($\vec{F}_e = -kx\,\hat{i}$, con $x=0$ en la longitud natural):**
  $$W_e = \int_{x_A}^{x_B} (-kx)\,dx = -\left(\frac{1}{2}k x_B^2 - \frac{1}{2}k x_A^2\right) = \frac{1}{2}k x_A^2 - \frac{1}{2}k x_B^2$$
  * Solo depende de las deformaciones inicial y final ($x_A, x_B$).

---

### 4. Fuerzas conservativas, no conservativas y Fuerza de roce

#### Fuerzas conservativas
* **Definición formal:** Una fuerza $\vec{F}$ es **conservativa** si el trabajo que realiza al mover una partícula entre dos puntos $A$ y $B$ es independiente de la trayectoria seguida (solo depende de las posiciones $A$ y $B$).
* **Caracterizaciones equivalentes (si cumple una, cumple todas):**
  1. El trabajo entre $A$ y $B$ no depende del camino elegido.
  2. Existe una función escalar de la posición llamada **energía potencial** $U(\vec{r})$ tal que $W_c = -\Delta U = U_A - U_B$.
  3. El trabajo es completamente reversible (la energía transferida puede recuperarse íntegramente).
* **Ejemplos del programa:** Peso (y gravitación universal), fuerza elástica ideal (Hooke).

#### Fuerzas no conservativas y Fuerza de roce
* **Definición formal:** Toda fuerza cuyo trabajo **sí depende de la trayectoria** (o cuyo trabajo en alguna curva cerrada es distinto de cero). No tiene asociada una energía potencial.
* **Fuerza de roce ($\vec{f}_r$):** Es el ejemplo típico de fuerza no conservativa (disipativa).
  * **Roce cinético ($\vec{f}_k$):** Se opone siempre a la velocidad relativa respecto a la superficie de apoyo ($f_k = \mu_k N$). Sobre una superficie fija, su trabajo a lo largo de una trayectoria de longitud total $d$ es:
    $$W_{f_k} = -f_k \cdot d = -\mu_k N d < 0$$
    Depende explícitamente del largo $d$ del recorrido; en una ida y vuelta (curva cerrada), $W_{f_k} = -2\mu_k N d \neq 0$. La energía mecánica perdida se transforma en energía interna (calor).
  * **Roce estático ($\vec{f}_s$, con $f_s \le \mu_s N$):** Si la superficie está fija y no hay deslizamiento, su trabajo es cero. Si la superficie se mueve arrastrando al cuerpo sin deslizar, puede hacer trabajo positivo o negativo.
---
### 5. Energía potencial ($U$)

* **Definición formal:** Función escalar de la posición asociada **exclusivamente a cada fuerza conservativa**. Su variación se define como el opuesto del trabajo realizado por dicha fuerza conservativa:
  $$\Delta U = U_B - U_A = -W_{c,\,A\to B} = -\int_{A}^{B} \vec{F}_c \cdot d\vec{r}$$
* **Expresiones del programa:**
  * **Energía potencial gravitatoria (cerca de la superficie terrestre, $g = \text{cte.}$):**
    $$U_g(y) = m g y$$
    *(el nivel $y = 0$ es arbitrario).*
  * **Energía potencial elástica (resorte ideal de constante $k$):**
    $$U_e(x) = \frac{1}{2} k x^2$$
    *(por convención, $x = 0$ corresponde a la longitud natural/sin deformar del resorte; siempre $U_e \ge 0$).*
* **Propiedad clave:** El valor absoluto de $U$ depende de la elección arbitraria del nivel de referencia ($U = 0$); lo único físicamente relevante son las **diferencias** $\Delta U$.
* **Condición de validez:** Solo existe $U$ para fuerzas **conservativas**. Nunca existe una "energía potencial del roce".

---

### 6. Energía mecánica ($E_m$) y Teoremas de Conservación

* **Definición formal:** La **energía mecánica** de una partícula (o sistema) es la suma de su energía cinética y todas sus energías potenciales asociadas a las fuerzas conservativas que actúan:
  $$E_m = E_c + U = E_c + U_g + U_e$$

#### Teorema del trabajo de las fuerzas no conservativas (Teorema Trabajo–Energía Mecánica)
Partiendo de $W_{\text{total}} = \Delta E_c$, separamos las fuerzas en conservativas y no conservativas ($W_{\text{total}} = W_c + W_{\text{nc}}$) y reemplazamos $W_c = -\Delta U$:
$$-\Delta U + W_{\text{nc}} = \Delta E_c \implies W_{\text{nc}} = \Delta E_c + \Delta U = \Delta E_m$$
* **Ecuación:**
  $$W_{\text{nc}} = \Delta E_m = E_{m,B} - E_{m,A}$$
* **Qué hace:** Cuantifica exactamente cuánta energía mecánica gana o pierde el sistema por acción de fuerzas externas aplicadas o disipativas (como el roce).

#### Principio de Conservación de la Energía Mecánica
* **Enunciado formal:** Si el **trabajo neto de las fuerzas no conservativas es nulo** ($W_{\text{nc}} = 0$), entonces la energía mecánica se mantiene constante a lo largo del movimiento:
  $$W_{\text{nc}} = 0 \implies \Delta E_m = 0 \implies E_{c,A} + U_A = E_{c,B} + U_B = \text{cte.}$$

* **Conservación de la energía total:** Cuando actúa el roce cinético, $E_m$ **no** se conserva ($\Delta E_m = W_{f_k} < 0$), pero la **energía total** sí se conserva porque la disminución de $E_m$ aparece como incremento de energía interna/térmica ($\Delta E_c + \Delta U + \Delta E_{\text{int}} = 0$ en un sistema aislado).
---
### 7. Síntesis de los teoremas energéticos

| Teorema | Ecuación | Cuándo vale | Qué incluye el trabajo $W$ |
| :--- | :--- | :--- | :--- |
| **Trabajo y Energía Cinética** | $W_{\text{total}} = \Delta E_c$ | **Siempre** (en SRI) | **Todas** las fuerzas (conservativas + no conservativas) |
| **Definición de Energía Potencial** | $W_c = -\Delta U$ | Solo para **fuerzas conservativas** | Solo fuerzas conservativas |
| **Trabajo de FNC y Energía Mecánica** | $W_{\text{nc}} = \Delta E_m$ | **Siempre** (en SRI, si $U$ incluye todas las conservativas) | Solo fuerzas **no conservativas** |
| **Conservación de Energía Mecánica** | $\Delta E_m = 0$ | Solo si **$W_{\text{nc}} = 0$** (en SRI) | Ninguna fuerza no conservativa hace trabajo neto |

---