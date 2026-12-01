-module(anillos).
-export([init/2, creator/2, worker/2, conectados/1]).

init(N, M) -> 
    P1 = spawn(?MODULE, conectados, [1]),
    Pn = creator(N, P1),

    P1 ! {set_next, Pn},
    P1 ! {msg, M},
    ok.

creator(1, Pid) ->
    Pid; 
creator(N, NextPid) -> 
    % El hilo principal informa la creación, no el proceso hijo.
    io:fwrite("Orquestador instanciando proceso ~p. Su objetivo es ~p~n", [N, NextPid]),
    Created = spawn(?MODULE, worker, [N, NextPid]),
    creator(N-1, Created).

conectados(Id) ->
    io:fwrite("Proceso ~p (P1) inicializado. Esperando cierre del anillo.~n", [self()]),
    receive
        {set_next, NextPid} -> 
            worker(Id, NextPid)
    end.

worker(Id, NPid) ->
    receive 
        {msg, 0} -> 
            io:fwrite("Proceso ~p alcanzó 0. Iniciando colapso.~n", [Id]),
            NPid ! exit;
            
        {msg, ValorMsg} -> 
            io:fwrite("Proceso ~p recibio mensaje: ~p~n", [Id, ValorMsg]),
            NPid ! {msg, ValorMsg - 1},
            worker(Id, NPid);
            
        exit -> 
            io:fwrite("Proceso ~p terminando.~n", [Id]),
            NPid ! exit
    end.