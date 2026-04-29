-module(ffi).
-export([start/2, identity/0]).

%% Spawn Fun as a process and register it under Name.
start(Name, Fun) when is_atom(Name), is_function(Fun, 0) ->
    Pid = spawn(Fun),
    register(Name, Pid),
    Pid.

%% Return the registered name of the calling process,
%% or 'undefined' if it isn't registered.
identity() ->
    case process_info(self(), registered_name) of
        {registered_name, Name} -> {ok, Name};
        []                      -> {error, nil}
    end.