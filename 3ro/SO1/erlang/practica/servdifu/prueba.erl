-module(prueba).
-include("difusion.hrl").
-export([correr/0]).

correr() ->
    % Iniciás el servidor
    servdifusion:init(),

    % Creás los clientes
    P1 = clientesdifu:iniciar(cliente1),
    P2 = clientesdifu:iniciar(cliente2),
    P3 = clientesdifu:iniciar(cliente3),

    % Los suscribís
    serverdifu ! #suscribirse{pid = P1},
    serverdifu ! #suscribirse{pid = P2},
    serverdifu ! #suscribirse{pid = P3},

    % Mandás mensajes
    servdifusion:mensaje(hola),
    timer:sleep(100),         %% le das tiempo a los procesos a imprimir

    % Desuscribís uno
    serverdifu ! #desuscribirse{pid = P2},
    servdifusion:mensaje(chau),
    timer:sleep(100),

    % Terminás
    servdifusion:terminar().
