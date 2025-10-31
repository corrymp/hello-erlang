-module(main).
-export([
    hello/0,
    hello/1,
    hello/2,
    custom_hello/0,
    custom_hello/1,
    custom_hello/2,
    test/0
]).

test() ->
    hello(2),
    hello(),
    hello("everyone"),
    custom_hello("everyone else"),
    custom_hello(2, "everyone in the back"),
    custom_hello("everyone at the front", 2),
    hello(2, "everyone everywhere"),
    {ok, "we good"}.

%% region hellos

%% prints `Hello World\n`
hello() ->
    io:format("Hello World~n").

%% takes `Name`, prints `Hello {Name}\n`
hello(Name) when is_list(Name) ->
    io:format("Hello ~s~n", [Name]);
%% takes `Count`, prints `Hello World\n` {Count} times
hello(Count) ->
    [spawn(fun hello/0) || _ <- lists:seq(1, Count)].

%% takes `Count` and `Name`, prints `Hello {Name}\n` {Count} times
hello(Count, Name) when is_list(Name) ->
    hello(Name, Count);
hello(Name, Count) ->
    [spawn(main, hello, [Name]) || _ <- lists:seq(1, Count)].

%% endregion

%% region user input

%% no inputs: get new input
custom_hello() ->
    custom_hello(string:trim(io:get_line(""))).

%% number passed: get input string
%% if string is also a valid number: recurse till it isn't (let user pick new number)
%% else: call hello with number and string
custom_hello(NumericInput) when is_integer(NumericInput), NumericInput > 0 ->
    StringInput = string:trim(io:get_line("")),
    try
        custom_hello(list_to_integer(StringInput))
    catch
        error:_ -> hello(NumericInput, StringInput)
    end;
%% string passed:
%% if string is a valid number: call number version
%% else: call hello with string
custom_hello(StringInput) ->
    try
        custom_hello(list_to_integer(StringInput))
    catch
        error:_ -> hello(StringInput)
    end.

%% number and string passed: call hello with number and string
custom_hello(Input1, Input2) ->
    hello(Input1, Input2).

%% #endregion
