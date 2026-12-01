-module(turnos).
-export([server/0 ,loop_ticket/1]).
-export([procesar_buffer/3]).

server() ->
	TicketPid = spawn(?MODULE, loop_ticket, [1]),

	{ok, ListenSocket} = gen_tcp:listen(8000, [{reuseaddr, true}]),
	wait_connect(ListenSocket, TicketPid).


loop_ticket(N) ->
	receive 
		{pedir, ClientPid} -> ClientPid ! {dado, N},
		loop_ticket(N+1)
	end.


wait_connect(ListenSocket, TicketPid) ->
    {ok, Socket} = gen_tcp:accept(ListenSocket),
    Pid = spawn(fun() -> get_request(Socket, [], TicketPid) end),
    ok = gen_tcp:controlling_process(Socket, Pid),
    
	ok = inet:setopts(Socket, [{active, true}]),
    wait_connect(ListenSocket, TicketPid).

get_request(Socket, Buffer, TicketPid) ->
	receive
		{tcp, Socket, Data} -> 
			NuevoBuffer = Buffer ++ Data,
			BufferRestante = procesar_buffer(NuevoBuffer, TicketPid, Socket),
			get_request(Socket, BufferRestante, TicketPid);
		{tcp_closed, Socket} -> ok;
		{tcp_error, Socket, _} -> ok %Manejar error
	end.


procesar_buffer("NUEVO\n" ++ Rest, TicketPid, Socket) ->
	TicketPid ! {pedir, self()},
	receive
		{dado, N} ->
			Respuesta = "Tu numero es el " ++ integer_to_list(N) ++ "\n",
			gen_tcp:send(Socket, Respuesta),
			procesar_buffer(Rest, TicketPid, Socket)
	end;


procesar_buffer(Buffer, _, _) -> 
	io:fwrite("DEBUG CAIDA: ~p~n", [Buffer]),
	Buffer.

