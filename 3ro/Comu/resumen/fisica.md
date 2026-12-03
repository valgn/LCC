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
  *Importante:* $S/N$ es la relación señal/ruido **lineal**. Si se da en decibeles: $\text{SNR}_{db} = 10\log_{10}(S/N)$.
- **Relación entre tasa de bits y tasa de símbolos:**
  $$\text{Tasa de bits (bps)} = \text{Tasa de símbolos (baudios)} \times \log_2(M)$$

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