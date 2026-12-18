# Formulario Completo — Modelos Físicos
---

## Bloque 1: Cinemática y Magnitudes Vectoriales

### Cinemática general
* **Desplazamiento:**
  $$\Delta\vec{r} = \vec{r}(t_2) - \vec{r}(t_1)$$
* **Velocidad y aceleración instantáneas:**
  $$\vec{v}(t) = \frac{d\vec{r}}{dt}, \qquad \vec{a}(t) = \frac{d\vec{v}}{dt} = \frac{d^2\vec{r}}{dt^2}$$
* **Descomposición intrínseca de la aceleración:**
  $$\vec{a} = \vec{a}_t + \vec{a}_n, \qquad a_t = \frac{d|\vec{v}|}{dt}, \qquad a_n = \frac{v^2}{R}, \qquad |\vec{a}| = \sqrt{a_t^2 + a_n^2}$$

### MRU ($\vec{a} = \vec{0}$)
$$a(t) = 0$$
$$v(t) = v_0 = \text{cte.}$$
$$x(t) = x_0 + v_0 (t - t_0)$$

### MRUV ($\vec{a} = \text{cte.}$, colineal con $\vec{v}_0$, con $t_0 = 0$)
$$a(t) = a = \text{cte.}$$
$$v(t) = v_0 + a t$$
$$x(t) = x_0 + v_0 t + \frac{1}{2} a t^2$$
$$v^2 = v_0^2 + 2a(x - x_0)$$

### Movimiento circular ($R = \text{cte.}$, ángulos en $\text{rad}$)
* **Definiciones angulares:**
  $$\omega = \frac{d\theta}{dt}, \qquad \alpha = \frac{d\omega}{dt} = \frac{d^2\theta}{dt^2}$$
* **Vínculo angular–lineal:**
  $$s = R\theta, \qquad v = \omega R, \qquad a_t = \alpha R, \qquad a_c = \frac{v^2}{R} = \omega^2 R$$
  $$\vec{v} = \vec{\omega} \wedge \vec{r}$$
* **MCU ($\alpha = 0$, $\omega = \text{cte.}$):**
  $$\theta(t) = \theta_0 + \omega t, \qquad T = \frac{2\pi}{\omega}, \qquad f = \frac{1}{T} = \frac{\omega}{2\pi}$$
* **MCUV ($\alpha = \text{cte.}$, con $t_0 = 0$):**
  $$\omega(t) = \omega_0 + \alpha t$$
  $$\theta(t) = \theta_0 + \omega_0 t + \frac{1}{2}\alpha t^2$$
  $$\omega^2 = \omega_0^2 + 2\alpha(\theta - \theta_0)$$

### Momento lineal, momento angular y torque (una partícula)
* **Momento lineal:**
  $$\vec{p} = m\vec{v}$$
* **Momento angular respecto de un polo $O$:**
  $$\vec{l}_O = \vec{r} \wedge \vec{p} = \vec{r} \wedge (m\vec{v})$$
* **Momento de una fuerza / Torque respecto de un polo $O$:**
  $$\vec{\tau}_O = \vec{M}_O = \vec{r} \wedge \vec{F}, \qquad |\vec{\tau}_O| = |\vec{r}|\,|\vec{F}|\,\operatorname{sen}\theta = d\,|\vec{F}|$$
* **Teorema del momento angular ($O$ fijo en SRI):**
  $$\sum \vec{\tau}_O = \frac{d\vec{l}_O}{dt}$$

---

## Bloque 2: Dinámica de una Partícula

### Leyes de Newton (en SRI)
* **Superposición:**
  $$\vec{F}_{\text{neta}} = \sum \vec{F}_i$$
* **Primera Ley (equilibrio):**
  $$\sum \vec{F} = \vec{0} \iff \vec{v} = \text{cte.} \iff \begin{cases} \sum F_x = 0 \\ \sum F_y = 0 \\ \sum F_z = 0 \end{cases}$$
* **Segunda Ley:**
  $$\sum \vec{F} = \frac{d\vec{p}}{dt} \quad \xrightarrow{m = \text{cte.}} \quad \sum \vec{F} = m\vec{a}$$
* **Tercera Ley:**
  $$\vec{F}_{AB} = -\vec{F}_{BA}$$

### Fuerzas particulares y dinámica circular
* **Peso (cerca de la superficie terrestre):**
  $$\vec{P} = m\vec{g}$$
* **Roce estático y cinético:**
  $$f_s \le \mu_s N \quad (f_{s,\text{máx}} = \mu_s N), \qquad f_k = \mu_k N$$
* **Fuerza elástica (Ley de Hooke):**
  $$\vec{F}_e = -k\,\Delta\vec{x} \qquad (F_x = -kx)$$
* **Dinámica circular (componente radial):**
  $$\sum F_c = m a_c = m\frac{v^2}{R} = m\omega^2 R$$

### Gravitación universal y caída libre
* **Ley de Gravitación Universal:**
  $$\vec{F}_{12} = -G\frac{m_1 m_2}{r^2}\hat{r}_{21}, \qquad |\vec{F}| = G\frac{m_1 m_2}{r^2}$$
* **Aceleración gravitatoria superficial ($h \ll R_T$):**
  $$g = \frac{G M_T}{R_T^2}$$
* **Caída libre ($\vec{a} = \vec{g}$, eje $y$ vertical hacia arriba):**
  $$a_y = -g, \qquad v_y(t) = v_{0y} - g t, \qquad y(t) = y_0 + v_{0y} t - \frac{1}{2} g t^2$$

### Movimiento Armónico Simple (MAS)
* **Ecuación dinámica y ecuación diferencial:**
  $$m\frac{d^2 x}{dt^2} = -kx \implies \frac{d^2 x}{dt^2} + \omega^2 x = 0$$
* **Frecuencia angular, período y frecuencia:**
  $$\omega = \sqrt{\frac{k}{m}} \quad (\text{resorte}), \qquad \omega = \sqrt{\frac{g}{L}} \quad (\text{péndulo simple, } \theta \ll 1)$$
  $$T = \frac{2\pi}{\omega} = 2\pi\sqrt{\frac{m}{k}}, \qquad f = \frac{1}{T} = \frac{\omega}{2\pi}$$
* **Soluciones cinemáticas y valores máximos:**
  $$x(t) = A\cos(\omega t + \phi)$$
  $$v(t) = -A\omega\operatorname{sen}(\omega t + \phi), \qquad |v|_{\text{máx}} = \omega A$$
  $$a(t) = -A\omega^2\cos(\omega t + \phi) = -\omega^2 x(t), \qquad |a|_{\text{máx}} = \omega^2 A$$

---

## Bloque 3: Trabajo y Energía

### Trabajo
* **Caso general:**
  $$W_{A \to B} = \int_{A}^{B} \vec{F} \cdot d\vec{r}$$
* **Fuerza constante en trayectoria rectilínea:**
  $$W = \vec{F} \cdot \Delta\vec{r} = |\vec{F}|\,|\Delta\vec{r}|\,\cos\theta$$
* **Trabajo total:**
  $$W_{\text{total}} = \sum_{i} W_i = \int_{A}^{B} \left(\sum_{i} \vec{F}_i\right) \cdot d\vec{r}$$
* **Trabajo del peso:**
  $$W_P = -mg\,\Delta y = -mg(y_B - y_A)$$
* **Trabajo de la fuerza elástica:**
  $$W_e = -\left(\frac{1}{2}k x_B^2 - \frac{1}{2}k x_A^2\right) = \frac{1}{2}k x_A^2 - \frac{1}{2}k x_B^2$$
* **Trabajo del roce cinético (superficie fija, distancia recorrida $d$):**
  $$W_{f_k} = -f_k\,d = -\mu_k N d$$

### Energías y fuerzas conservativas
* **Energía cinética:**
  $$E_c = \frac{1}{2} m v^2$$
* **Caracterización de fuerza conservativa y energía potencial:**
  $$\Delta U = -\int_{A}^{B} \vec{F}_c \cdot d\vec{r}$$
* **Energías potenciales particulares:**
  $$U_g = m g y, \qquad U_e = \frac{1}{2} k x^2$$
* **Energía mecánica:**
  $$E_m = E_c + U = E_c + U_g + U_e$$
* **Energía mecánica en un MAS ideal:**
  $$E_m = \frac{1}{2} m v^2 + \frac{1}{2} k x^2 = \frac{1}{2} k A^2 = \text{cte.}$$

### Teoremas energéticos (en SRI)
* **Teorema del Trabajo y la Energía Cinética (vale siempre):**
  $$W_{\text{total}} = \Delta E_c = \frac{1}{2} m v_B^2 - \frac{1}{2} m v_A^2$$
* **Teorema del Trabajo de Fuerzas No Conservativas:**
  $$W_{\text{nc}} = \Delta E_m = E_{m,B} - E_{m,A}$$
* **Conservación de la Energía Mecánica:**
  $$W_{\text{nc}} = 0 \implies \Delta E_m = 0 \implies E_{c,A} + U_A = E_{c,B} + U_B = \text{cte.}$$

---

## Bloque 4: Sistemas de Partículas

### Fuerzas internas y externas (en SRI, $m_i = \text{cte.}$)
* **Segunda Ley para la partícula $i$:**
  $$\vec{F}_i^{\text{ext}} + \sum_{j \neq i} \vec{f}_{ij} = m_i \vec{a}_i$$
* **Cancelación de fuerzas internas (3.ª Ley de Newton):**
  $$\vec{f}_{ij} = -\vec{f}_{ji} \implies \sum_{i=1}^{N} \sum_{j \neq i} \vec{f}_{ij} = \vec{0}$$
  $$\sum_{i=1}^{N} \vec{F}_i^{\text{ext}} = \sum_{i=1}^{N} m_i \vec{a}_i$$

### Centro de masa ($G$)
* **Masa total:**
  $$M = \sum_{i=1}^{N} m_i$$
* **Posición del CM:**
  $$\vec{r}_G = \frac{1}{M}\sum_{i=1}^{N} m_i \vec{r}_i \iff \begin{cases} x_G = \dfrac{1}{M}\sum_{i=1}^{N} m_i x_i \\[6pt] y_G = \dfrac{1}{M}\sum_{i=1}^{N} m_i y_i \\[6pt] z_G = \dfrac{1}{M}\sum_{i=1}^{N} m_i z_i \end{cases}$$
* **Velocidad del CM:**
  $$\vec{v}_G = \frac{d\vec{r}_G}{dt} = \frac{1}{M}\sum_{i=1}^{N} m_i \vec{v}_i$$
* **Aceleración del CM:**
  $$\vec{a}_G = \frac{d\vec{v}_G}{dt} = \frac{1}{M}\sum_{i=1}^{N} m_i \vec{a}_i$$

### Propiedad de subsistemas (partición en $K$ subsistemas)
$$M = \sum_{k=1}^{K} M_k$$
$$\vec{r}_G = \frac{1}{M}\sum_{k=1}^{K} M_k \vec{r}_{G_k}, \qquad \vec{v}_G = \frac{1}{M}\sum_{k=1}^{K} M_k \vec{v}_{G_k}, \qquad \vec{a}_G = \frac{1}{M}\sum_{k=1}^{K} M_k \vec{a}_{G_k}$$
* **Sistema con hueco (resta del subsistema 2 al 1):**
  $$\vec{r}_G = \frac{M_1 \vec{r}_{G_1} - M_2 \vec{r}_{G_2}}{M_1 - M_2}$$

### Momento lineal total y Primera Ecuación Cardinal (en SRI)
* **Momento lineal total del sistema:**
  $$\vec{P} = \sum_{i=1}^{N} \vec{p}_i = \sum_{i=1}^{N} m_i \vec{v}_i = M\vec{v}_G$$
* **Primera Ecuación Cardinal:**
  $$\sum \vec{F}^{\text{ext}} = \frac{d\vec{P}}{dt} \quad \xrightarrow{M = \text{cte.}} \quad \sum \vec{F}^{\text{ext}} = M\vec{a}_G$$
* **Impulso lineal externo:**
  $$\vec{J}^{\text{ext}} = \int_{t_1}^{t_2} \sum \vec{F}^{\text{ext}}\,dt = \Delta\vec{P}$$
* **Conservación del momento lineal:**
  $$\sum \vec{F}^{\text{ext}} = \vec{0} \implies \vec{P} = \text{cte.} \iff \vec{v}_G = \text{cte.} \quad (\vec{a}_G = \vec{0})$$

### Momento angular total y Segunda Ecuación Cardinal (en SRI, fuerzas internas centrales)
* **Momento angular total respecto a un polo $O$:**
  $$\vec{L}_O = \sum_{i=1}^{N} (\vec{r}_i - \vec{r}_O) \wedge m_i \vec{v}_i$$
* **Momento (torque) neto de las fuerzas externas respecto a $O$:**
  $$\sum \vec{M}_O^{\text{ext}} = \sum \vec{\tau}_O^{\text{ext}} = \sum_{i=1}^{N} (\vec{r}_i - \vec{r}_O) \wedge \vec{F}_i^{\text{ext}}$$
* **Cancelación de momentos internos (3.ª Ley fuerte / fuerzas centrales):**
  $$\sum_{i=1}^{N} \sum_{j \neq i} (\vec{r}_i - \vec{r}_O) \wedge \vec{f}_{ij} = \vec{0}$$
* **Segunda Ecuación Cardinal (forma reducida: $O$ fijo en SRI, $O \equiv G$, o $\vec{v}_O \parallel \vec{v}_G$):**
  $$\sum \vec{M}_O^{\text{ext}} = \frac{d\vec{L}_O}{dt}$$

* **Descomposición del momento angular:**
  $$\vec{L}_O = \vec{L}_G + (\vec{r}_G - \vec{r}_O) \wedge M\vec{v}_G$$
* **Conservación del momento angular ($O$ fijo o $O \equiv G$):**
  $$\sum \vec{M}_O^{\text{ext}} = \vec{0} \implies \vec{L}_O = \text{cte.}$$