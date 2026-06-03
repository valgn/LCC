-module(temporizador).
-export[(wait/1) ,(cronometro/3), (cronometrar/9)].


wait(Milisegundos) -> 
    timer:sleep(Milisegundos).


cronometro(Fun, Hasta, Periodo) ->
    if 
        Hasta > 0 ->
            Fun(),
            wait(Periodo),
            cronometro(Fun, Hasta - Periodo, Periodo);
        true ->
            ok     
    end.

cronometrar(Fun, Hasta, Periodo) ->
    MiProceso = self(),
    spawn(fun() -> cronometro(Fun, Hasta, Periodo), MiProceso ! continuar_ejecucion end),
    ok.