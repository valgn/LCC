-module(echo).
-export([start/0]).
-export([accept_loop/1, init_recep/1, recepcion/1]).

start() ->
    {ok, ListenSocket} = gen_tcp:listen(8000, [{reuseaddr, true}, {active, false}]),
    spawn(?MODULE, accept_loop, [ListenSocket]),
    ok.

accept_loop(ListenSocket) ->
    {ok, Socket} = gen_tcp:accept(ListenSocket),
    Recepcionista = spawn(?MODULE, init_recep, [Socket]),

    gen_tcp:controlling_process(Socket, Recepcionista),
    Recepcionista ! empeza,
    % Seguimos escuchando
    accept_loop(ListenSocket).

init_recep(Socket) ->
    receive 
        empeza -> 
            ok
    end,
    recepcion(Socket).

recepcion(Socket) ->
    case gen_tcp:recv(Socket, 0) of 
        {ok, Data} ->
            gen_tcp:send(Socket, Data),
            recepcion(Socket);
        {error, closed} ->
            cerrado
    end.
