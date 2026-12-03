solve :-
    Characters = [wolf, nif, naf, nuf],
    
    ThemeWolf = fauna,
    
    PigThemes = [flora, sport, cosmos],
    permutation(PigThemes, [ThemeNif, ThemeNaf, ThemeNuf]),
    
    Themes = [
        wolf-ThemeWolf,
        nif-ThemeNif,
        naf-ThemeNaf, 
        nuf-ThemeNuf
    ],
    
    permutation(Characters, Seating),
    
    left_of(wolf, naf, Seating),
    
    member(CosmosCollector-cosmos, Themes),
    right_of(nif, CosmosCollector, Seating),
    
    opposite(nuf, naf, Seating),
    
    member(nuf-ThemeNuf, Themes),
    ThemeNuf \= sport,
    
    format('~nРезультаты:~n'),
    format('============~n~n'),
    format('Рассадка за круглым столом (по часовой стрелке):~n'),
    format('  ~w~n~n', [Seating]),
    format('Коллекции марок:~n'),
    forall(member(Person-Theme, Themes),
           format('  ~w собирает ~w~n', [Person, Theme])).

left_of(X, Y, List) :-
    length(List, Length),
    nth0(PosX, List, X),       
    nth0(PosY, List, Y),       
    PosY =:= (PosX + 1) mod Length.

right_of(X, Y, List) :-
    left_of(Y, X, List).       

opposite(X, Y, List) :-
    length(List, Length),
    nth0(PosX, List, X),         
    nth0(PosY, List, Y),        
    (PosY =:= (PosX + (Length div 2)) mod Length).

start :-
    (solve -> true; format('Нет решений~n')).
