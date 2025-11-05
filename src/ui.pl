% ui.pl
% Interação com o usuário via console
:- dynamic obs/1.

% pergunta binária (s/n)
pergunta(Campo, Texto) :-
    format("~w (s/n): ", [Texto]),
    read(Ans0),
    downcase_atom(Ans0, Ans),
    ( Ans == s ->
        Term =.. [Campo, sim], assertz(obs(Term))
    ; Ans == n ->
        Term =.. [Campo, nao], assertz(obs(Term))
    ; format("Entrada invalida. Digite s ou n.~n"),
      pergunta(Campo, Texto)
    ).

% perguntas 
coletar_observacoes :-
    format("Gasto total do cliente (em reais, ex: 1234.56): "),
    read(Gasto),
    ( number(Gasto) -> assertz(obs(gasto(Gasto))) ; assertz(obs(gasto(0))) ),

    format("Frequencia de compras (vezes por mes, inteiro): "),
    read(Freq),
    ( integer(Freq) -> assertz(obs(frequencia(Freq))) ; assertz(obs(frequencia(0))) ),

    format("Anos como cliente (inteiro): "),
    read(Anos),
    ( integer(Anos) -> assertz(obs(anos(Anos))) ; assertz(obs(anos(0))) ),

    format("Indicacoes realizadas (numero inteiro): "),
    read(Ind),
    ( integer(Ind) -> assertz(obs(indicacoes(Ind))) ; assertz(obs(indicacoes(0))) ),

    pergunta(promocao, "Participou de promocao (ativa)"),
    format("Numero de reclamacoes recentes (inteiro): "),
    read(Rec),
    ( integer(Rec) -> assertz(obs(reclamacoes(Rec))) ; assertz(obs(reclamacoes(0))) ).

cleanup :- retractall(obs(_)).
