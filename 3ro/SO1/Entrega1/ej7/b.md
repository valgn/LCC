# ITEM B

## ¿Pueden ordenarse los recursos para evitar el problema?

No se pueden ordenar los recursos para evitar el problema.
Sea un orden r1 < r2 < r3. Para respetarlo, los fumadores deben solicitar los recursos en esa misma secuencia: 

Fumador 1 (requiere r1, r2).
Fumador 2 (requiere r2, r3).
Fumador 3 (requiere r1, r3).

Supongamos que el agente elige proveer r1 y r3. La secuencia que lleva al deadlock es la siguiente: 

El Fumador 1 y Fumador 3 intentan tomar r1. Por no determinismo, el scheduler asigna r1 al Fumador 1. El Fumador 1 avanza e intenta consumir r2. Al no haber sido provisto por el agente, el Fumador 1 se bloquea reteniendo inútilmente r1. El Fumador 3 se bloquea esperando r1 (ya consumido por el Fumador 1). El Fumador 2 intenta tomar r2 y también se bloquea. 

Por lo tanto, se produce un deadlock. Los fumadores esperan recursos que no recibirán, y el agente espera la señal otra_vez que ningún fumador podrá enviar.