% Machine-checked lemmas for cicdorder: each lemma(Name, In, Out) must hold
% for every io(In, Out) pair (see PROOF.md).

lemma_name(deps_first).
lemma_name(permutation_of_stages).
lemma_name(lexicographically_least).

lemma(deps_first, Stages, O) :- forall((member(s(N, Ds), Stages), member(D, Ds)), before(D, N, O)).
lemma(permutation_of_stages, Stages, O) :- findall(N, member(s(N, _), Stages), Ns), msort(Ns, A), msort(O, A).
lemma(lexicographically_least, Stages, O) :- least(O, Stages, []).
before(A, B, O) :- nth1(I, O, A), nth1(J, O, B), I < J.
least([], _, _).
least([N|T], St, Done) :- findall(X, (member(s(X, Ds), St), \+ memberchk(X, Done), forall(member(D, Ds), memberchk(D, Done))), R), min_member(N, R), least(T, St, [N|Done]).
