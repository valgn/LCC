-module (ejafter).
-export([sleep/1 ,empty_mailbox/0 ,priority_process/0]).

sleep(Tiempo) ->
    receive
    after 
        Tiempo -> ok
    end.

empty_mailbox ->
    receive 
        _ -> empty_mailbox();
        after
            0 -> ok
    end.

priority_process ->
    receive
        {Msg1, Msg2} -> 