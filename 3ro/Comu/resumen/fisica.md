# Unidad: Capa Física

> **Modulación digital:** Conversión de flujos de bits en señales físicas (banda base o pasa banda) aptas para transmitirse por un canal.
>
> **Scrambling:** Utilizado en algunos esquemas de modulación/codificación; aplica un XOR entre el flujo de datos y una secuencia pseudoaleatoria para evitar ráfagas largas de 0s o 1s (facilita la sincronización sin aumentar el ancho de banda).

## Codificación y Multiplexación

- **NRZ (Non-Return to Zero):** Representa `1` con voltaje positivo y `0` con voltaje negativo. **Desventaja:** ante secuencias largas de `0`s o `1`s no hay transiciones, lo que impide recuperar el reloj del transmisor (y genera componente de continua).
- **NRZI (Non-Return to Zero Inverted):** Es una variante de NRZ que resuelve parcialmente la sincronización. Un 1 se representa como una transicion de voltaje, un 0 como ausencia de transición.
- **Codificación Manchester:** Combina los datos con la señal de reloj mediante un XOR, garantizando una transición en la mitad de cada bit para recuperar el reloj. **Desventaja:** requiere el doble de ancho de banda que NRZ.
- **Codificacion Bipolar:** Utiliza tres niveles de voltaje: Positivo, negativo y cero. Un 1 representa voltaje positivo y negativo, un 0 como el cero. 
- **Banda base:** La señal ocupa frecuencias desde $0$ hasta un máximo (típico en LANs cableadas).
- **Pasa banda:** La señal se desplaza a un rango de frecuencias mediante modulación de amplitud (**ASK**), frecuencia (**FSK**), fase (**PSK**) o amplitud y fase (**QAM**). Se usa en medios inalámbricos.
- **FDM (División de Frecuencia):** Asigna una banda de frecuencia a cada usuario, separadas por **bandas de guarda** para evitar interferencias.
- **TDM (División de Tiempo):** Asigna todo el espectro a un usuario por turnos en ranuras de tiempo fijas. En **STDM** (estadística), las ranuras se asignan dinámicamente bajo demanda.
- **Recuperación de Reloj:** El receptor debe saber cuando termina un simbolo y empieza el siguiente para poder decodificar los bits de forma correcta. Esto lo resuelve la codificación Manchester.

## Límites teóricos de transmisión

- **Teorema de Nyquist (canal ideal sin ruido):**
  $$C_{\max} = 2B \log_2(M) \quad [\text{bps}]$$
  donde $B$ es el ancho de banda (Hz) y $M$ la cantidad de niveles/símbolos discretos. Para reconstruir una señal limitada a un ancho de banda $B$ se requieren al menos $2B$ **muestras por segundo**.
- **Teorema de Shannon (canal con ruido térmico):**
  $$C_{\max} = B \log_2\left(1 + \frac{S}{N}\right) \quad [\text{bps}]$$
  *Importante:* $S/N$ es la relación señal/ruido **lineal**. Si se da en decibeles: $\text{SNR}_{\text{dB}} = 10\log_{10}(S/N)$.
- **Relación entre tasa de bits y tasa de símbolos:**
  $$\text{Tasa de bits (bps)} = \text{Tasa de símbolos (baudios)} \times \log_2(M)$$
  ### Relación entre Nyquist y Shannon (límite real y pregunta clásica de final)
- **Límite indirecto de niveles:** Aunque la fórmula de Nyquist ($C_{\max} = 2B \log_2(M)$) sugiere que podrías aumentar la capacidad indefinidamente subiendo $M$, en un canal real con ruido el techo absoluto lo fija Shannon ($C_{\max} = B \log_2(1 + S/N)$). Igualando ambos límites se obtiene la cota máxima de niveles distinguibles:
  $$M \le \sqrt{1 + \frac{S}{N}}$$
  Si intentás aumentar $M$ sin mejorar $S/N$, los niveles de señal quedan demasiado juntos y se confunden con el ruido térmico, haciendo imposible regenerar los bits en el receptor.
- **Cómo aumentar la velocidad de un enlace que ya opera en el límite de Shannon (con $B$ fijo):**
  - Se deben modificar **dos parámetros a la vez**: **aumentar la potencia** (para subir $S/N$ y elevar el techo de Shannon) **y aumentar la cantidad de bits por símbolo / niveles $M$** (para aprovechar efectivamente esa nueva capacidad).
  - *Por qué no alcanza solo subir la potencia:* aumenta la capacidad teórica máxima, pero si la modulación sigue enviando los mismos bits por símbolo a la misma tasa, la velocidad real no cambia.
  - *Por qué no sirve solo subir $M$:* al mantener la misma $S/N$, los niveles se solapan con el ruido y se pierde información.
  - *Por qué no sirve aumentar la tasa de símbolos (baudios):* con ancho de banda $B$ fijo, Nyquist acota la tasa máxima de símbolos a $2B$ baudios para evitar interferencia intersimbólica.

## Ancho de banda: Digital vs. Analógico

| Aspecto | Digital | Analógico |
| :--- | :--- | :--- |
| **Definición** | Tasa máxima de bits que puede transmitir un canal físico. | Rango de frecuencias que pasa por un canal sin atenuación significativa. |
| **Unidad / Criterio** | Bits por segundo (bps). | Hertz (Hz); se mide hasta que la potencia cae a la mitad ($-3\text{ dB}$). |

## Medios de transmisión físicos
##### **Los enlaces de comunicacion se clasifican segun su direccionalidad:** 
- Estos modos son:
  - *Simplex*: La transmision de datos ocurre en una sola dirección
  - *Half - Duplex*: La transmisión ocurre en ambas direcciones pero de forma alternada.
  - *Full - Duplex*: La comunicación puede ocurrir en ambas direcciones de manera simultanea.


- **Par trenzado:** Consiste en dos cables de cobre aislados. Dos cables paralelos actúan como una antena. Al trenzarlos, las ondas electromagneticas emitidas por los cables se cancelan. Se pueden tender kilometros de par trenzado sin amplificación. El ancho de banda depende del ancho del cable.
- **Cable coaxial:** Mayor blindaje y mayor ancho de banda que el par trenzado. Está compuesto por un alambre central de cobre recubierto de material aislante. 
- **Lineas electricas:** Propone la reutilizacion de cableado electrico existente dentro de un edificio para transporte de datos. Tiene deficiencias causadas por el ruido electrico generado por electrodomesticos.
- **Fibra óptica:** Inmune a interferencias electromagnéticas, muy baja atenuación y difícil de intervenir (segura frente al espionaje). Consta de fuente de luz (LED/láser), medio (fibra) y detector (fotodiodo): pulso de luz = `1`, ausencia = `0`. Puede ser **multimodo** (cortas distancias) o **monomodo** (largas distancias).
  - En redes interiores, aunque la fibra optica ofrece un ancho de banda y alcance superiores en LAN, el cable de par trenzado no blindado (UTP) es predominante en cableado horizontal por conveniencia economica y practica. 
- **Medios magnéticos:** Tienen un **ancho de banda (tasa promedio) enorme**, pero una **latencia (retardo) pésima**.
- ### Comparativa: Par Trenzado (UTP Cat 6) vs. Fibra Óptica

| Aspecto | Par Trenzado (UTP Cat 6) | Fibra Óptica |
| :--- | :--- | :--- |
| **Costo (cable, interfaces y despliegue)** | **Bajo.** Cable económico y placas estándar sin conversores adicionales. | **Alto.** Cable, transceptores ópticos y conversores de medios más costosos. |
| **Instalación y mantenimiento** | **Simple.** Tecnología muy familiar, conectores fáciles de armar y mantener. | **Compleja.** Requiere equipamiento y personal especializado (empalmes, conectores). |
| **Fragilidad mecánica** | **Robusto.** Tolera mejor dobleces y manipulación en interiores. | **Frágil.** Más sensible a roturas y radios de curvatura cerrados. |
| **Alcance típico sin repetidores** | **Corto:** hasta ~100 m en Ethernet. | **Largo:** kilómetros (muy baja atenuación). |
| **Ancho de banda** | **Moderado/Alto** (suficiente para LANs de oficina/hogar). | **Muy alto** (muy superior al cobre). |
| **Inmunidad a interferencias (EMI) y seguridad** | **Susceptible** a interferencias electromagnéticas fuertes y más fácil de intervenir. | **Inmune** a EMI y muy difícil de intervenir (segura frente al espionaje). |

- **Cuándo conviene cada uno:**
  - **UTP (Cat 6):** En redes interiores/LAN con tramos **menores a 100 m**, presupuesto acotado y sin exigencias extremas de ancho de banda o ruido electromagnético.
  - **Fibra óptica:** En enlaces largos (más de 100 m o troncales entre edificios), altos requerimientos de ancho de banda, entornos con fuerte interferencia eléctrica o alta exigencia de seguridad física.

### Ventajas de 10BaseT (par trenzado) frente al cable coaxial (10Base5 / 10Base2)

- **Detección y aislamiento de fallos:** Al conectar cada computadora por par trenzado a un concentrador/switch (topología en estrella), si se corta un cable solo cae ese equipo y la falla se localiza al instante (en el bus coaxial un corte interrumpe toda la red y es difícil encontrar dónde ocurrió).
- **Menor costo:** El cableado de par trenzado y su despliegue resultan mucho más económicos.
- **Sin hardware especial de acople:** Elimina la necesidad de transceptores externos (derivaciones vampiro en 10Base5) y conectores T/BNC (en 10Base2).