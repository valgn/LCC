-module(sync).
-export([libre/0, ocupado/0]).
-export([createLock/0, lock/1, unlock/1, destroyLock/1]).
-export([sem_accion/2]).
-export([createSem/1, semP/1, semV/1, destroySem/1]).
-export([testLock/0, testSem/0]).

libre() ->
    receive
        {lock, Pid} -> 
            Pid ! ok,
            ocupado()
    end.

ocupado() ->
    receive
        unlock -> libre()
    end.

createLock() -> 
    spawn(?MODULE, libre, []).

lock(L) -> 
    L ! {lock, self()},
    receive
        ok -> ok
    end.

unlock(L) -> 
    L ! unlock.


destroyLock(L) -> 
    exit(L, kill).

sem_accion(N, Esperando) ->
    receive
        {wait, Pid} -> 
            if  
                N > 0 -> Pid ! ok,
                        sem_accion(N - 1, Esperando);
                true  -> sem_accion(N, [Pid | Esperando])
            end;
        postear    -> 
            case Esperando of
                []              -> sem_accion(N + 1, Esperando);
                [Cabeza | Cola] -> Cabeza ! ok,
                                   sem_accion(N, Cola)
            end                    
    end.

createSem(N) -> 
    spawn(?MODULE, sem_accion, [N, []]).
    
destroySem(S) -> exit(S, kill).

semP(S) ->
    S ! {wait, self()},
    receive 
        ok -> ok
    end.

semV(S) -> 
    S ! postear.


f(L, W) ->
    lock(L),
    % regioncritica(),
    io:format("uno ~p~n", [self()]),
    io:format("dos ~p~n", [self()]),
    io:format("tre ~p~n", [self()]),
    io:format("cua ~p~n", [self()]),
    unlock(L),
    W ! finished.

waiter(L, 0) ->
    destroyLock(L);
waiter(L, N) ->
    receive
        finished -> waiter(L, N - 1)
    end.

waiter_sem(S, 0) ->
    destroySem(S);
waiter_sem(S, N) ->
    receive
        finished -> waiter_sem(S, N - 1)
    end.

testLock() ->
    L = createLock(),
    W = spawn(fun() -> waiter(L, 3) end),
    spawn(fun() -> f(L, W) end),
    spawn(fun() -> f(L, W) end),
    spawn(fun() -> f(L, W) end),
    ok.

sem(S, W) ->
    semP(S),
    %regioncritica(), bueno, casi....
    io:format("uno ~p~n", [self()]),
    io:format("dos ~p~n", [self()]),
    io:format("tre ~p~n", [self()]),
    io:format("cua ~p~n", [self()]),
    io:format("cin ~p~n", [self()]),
    io:format("sei ~p~n", [self()]),
    semV(S),
    W ! finished.


testSem() ->
    % a lo sumo dos usando io al mismo tiempo
    S = createSem(2),
    W = spawn(fun() -> waiter_sem(S, 5) end),
    spawn(fun() -> sem(S, W) end),
    spawn(fun() -> sem(S, W) end),
    spawn(fun() -> sem(S, W) end),
    spawn(fun() -> sem(S, W) end),
    spawn(fun() -> sem(S, W) end),
    ok.
