% rules.pl
% Regras e meta/1
:- dynamic obs/1.
% meta retorna resultado(nivel(Nivel), pontos(Total), recomendacao(Recompensa))
meta(resultado(nivel(Nivel), pontos(TotalPts), recomendacao(Recomp))) :-
    % pontos por partes
    pontos_gasto(Pgasto),
    pontos_frequencia(Pfreq),
    pontos_tempo(Panos),
    pontos_indicacoes(Pref),
    pontos_promocao(Ppromo),
    penalidades(Penal),
    % soma e aplica multiplicadores
    Raw is Pgasto * Pfreq,
    AfterPromo is round(Raw * Ppromo),
    Sum1 is AfterPromo + Panos + Pref,
    Total is Sum1 - Penal,
    ( Total < 0 -> TotalPts = 0 ; TotalPts = Total ),
    nivel_por_pontos(TotalPts, Nivel),
    recomendacao_por_nivel(Nivel, Recomp),
    Recomp =.. [RecompAtom|_], % mantém estrutura
    Recomp = RecompAtom.      % retorna a functor ex: desconto_medio

% Predicados auxiliares

% ponto do gasto (valor_em_reais * fator)
pontos_gasto(Pontos) :-
    obs(gasto(Valor)),
    pontos_por_real(Pr),
    Temp is round(Valor * Pr),
    Pontos = Temp.
pontos_gasto(0) :- \+ obs(gasto(_)).

% multiplicador por frequencia compras x mes
pontos_frequencia(Fator) :-
    ( obs(frequencia(M)) ->
        ( M >= 4 -> frequencia_factor(4, Fator)
        ; frequencia_factor(M, Fator) )
    ; frequencia_factor(0, Fator) ).

% bonus por tempo de cliente em anos
pontos_tempo(Bonus) :-
    ( obs(anos(A)) ->
        ( A >= 5 -> anos_bonus(5, Bonus)
        ; ( A >= 3 -> anos_bonus(3, Bonus)
          ; ( A >= 2 -> anos_bonus(2, Bonus)
            ; ( A >= 1 -> anos_bonus(1, Bonus)
              ; anos_bonus(0, Bonus) ) ) ) )
    ; Bonus = 0 ).

% pontos por indicacoes
pontos_indicacoes(Total) :-
    ( obs(indicacoes(N)) ->
        pontos_por_indicacao(P),
        Total is N * P
    ; Total = 0 ).

% factor de promocao
pontos_promocao(Factor) :-
    ( obs(promocao(sim)) -> promocao_factor(sim, Factor)
    ; promocao_factor(nao, Factor) ).

% penalidades de reclamacoes
penalidades(TotalPenal) :-
    ( obs(reclamacoes(N)) ->
        penalidade_por_reclamacao(PenalPor),
        TotalPenal is N * PenalPor
    ; TotalPenal = 0 ).

% determina nivel por pontos acumulados
nivel_por_pontos(Pts, Nivel) :-
    nivel_threshold(Nivel, Min, Max),
    Pts >= Min,
    Pts =< Max, !.

% auxiliares para explicar - explain.pl
