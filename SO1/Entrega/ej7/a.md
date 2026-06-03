# ITEM A

## ¿Cómo puede ocurrir un deadlock en esta implementación ingenua?

El deadlock en esta implementacion puede ocurrir en el momento en el que el agente libera dos recursos que satisfacen, por ejemplo, al fumador uno (Tabaco y Papel). Teoricamente, el fumador uno deberia aprovechar dichos recursos, fumar y luego liberarlos. Sin embargo, podemos encontrarnos en la situacion en la que el fumador tres tome el papel antes que él. Por otro lado, como el agente proveyó tabaco, el fumador tres nunca va a recibir fosforos, por lo tanto nunca va liberar el papel. Finalmente, nos encontramos que el fumador uno queda en estado de espera indefinido ya que el tres posee el recurso que el uno necesita. 