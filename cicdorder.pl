%% cicdorder - Deterministic topological ordering of CI/CD stages
%% Based on: Lucian CI/CD (luciancicd, luciancicd2)
%% Author: Lucian Green, with Claude (Opus 5.5)

run(Stages, Order) :- kahn(Stages, [], Order).

kahn([], _, []) :- !.
kahn(Stages, Done, [N|Order]) :-
    findall(X, (member(s(X, Ds), Stages), subset_of(Ds, Done)), Ready),
    msort(Ready, [N|_]),
    select(s(N, _), Stages, Rest), !,
    kahn(Rest, [N|Done], Order).

subset_of(Ds, Done) :- forall(member(D, Ds), memberchk(D, Done)).
