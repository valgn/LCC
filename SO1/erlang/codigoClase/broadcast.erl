-module(broadcast).

%% Librería
% Funciones control
-export([start/0,stop/1]).
% Funciones interacción
-export([broadcast/2,registrar/1]).
%%%
-export([loopBroadcast/1]).

-export([test/0,client/1]).


start() ->
  spawn(?MODULE, loopBroadcast, [[]]).

stop(Broadcast) ->
  Broadcast ! stopp.

broadcast(Broadcast, Msg) ->
  Broadcast ! {brod, Msg}.

registrar(Broadcast) ->
  Broadcast ! {reg, self()}.

loopBroadcast(RegisteredPids) ->
    receive 
        {reg, Pid}  -> io:fwrite("Se registro el ~p al servicio de broadcast ~n", [Pid]),
                      loopBroadcast([Pid | RegisteredPids]);
        {brod, Msg} -> lists:foreach(fun (Pid) -> Pid ! Msg end , RegisteredPids),
                       loopBroadcast(RegisteredPids);
        stopp       -> ok
    end.

client(Broadcast) ->
  registrar(Broadcast),
  client_loop().

client_loop() -> 
                receive
                  stopp -> ok;
                  Msg -> io:fwrite("El cliente ~p recibio el mensaje ~p ~n", [self(), Msg]),
                         client_loop()
                end.


test() ->
  BroadcastPid = start(),
  C1 = spawn(?MODULE, client, [BroadcastPid]),
  C2 = spawn(?MODULE, client, [BroadcastPid]),
  C3 = spawn(?MODULE, client, [BroadcastPid]),
  timer:sleep(100),
  broadcast(BroadcastPid, "Mensaje para cliente"),
  timer:sleep(100),
  stop(BroadcastPid),
  C1 ! stopp,
  C2 ! stopp,
  C3 ! stopp,
  ok.






