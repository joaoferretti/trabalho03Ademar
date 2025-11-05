% explain.pl
% Imprime trilha simples das regras utilizadas e valores intermediarios
:- dynamic obs/1.

explicar(resultado(nivel(Nivel), pontos(TotalPts), recomendacao(Recomp))) :-
    % pega observacoes (com defaults)
    (obs(gasto(G)) -> true ; G = 0),
    (obs(frequencia(F)) -> true ; F = 0),
    (obs(anos(A)) -> true ; A = 0),
    (obs(indicacoes(I)) -> true ; I = 0),
    ( (obs(promocao(sim)) -> Ppromo = sim ; Ppromo = nao) ),
    (obs(reclamacoes(R)) -> true ; R = 0),

    % recalcula para exibir
    pontos_por_real(Pr),
    Pgasto is round(G * Pr),
    ( F >= 4 -> frequencia_factor(4, Ff) ; frequencia_factor(F, Ff) ),
    ( Ppromo == sim -> promocao_factor(sim, PromoF) ; promocao_factor(nao, PromoF) ),
    ( A >= 5 -> anos_bonus(5, BonusA)
    ; A >= 3 -> anos_bonus(3, BonusA)
    ; A >= 2 -> anos_bonus(2, BonusA)
    ; A >= 1 -> anos_bonus(1, BonusA)
    ; anos_bonus(0, BonusA) ),
    pontos_por_indicacao(Pind),
    PontosInd is I * Pind,
    % penalidade
    penalidade_por_reclamacao(PenalPor),
    PenalTotal is R * PenalPor,
    % calculo final
    Raw is round(Pgasto * Ff),
    AfterPromo is round(Raw * PromoF),
    Sum1 is AfterPromo + BonusA + PontosInd,
    Final is Sum1 - PenalTotal,
    ( Final < 0 -> FinalPts = 0 ; FinalPts = Final ),

    % explicacao detalhada
    format("~n[Explicacao]~n"),
    format("- Gasto (R$): ~w  | Pontos por real: ~w  -> Pontos_gasto: ~w~n", [G, Pr, Pgasto]),
    format("- Frequencia (compras/mês): ~w  -> multiplicador: ~2f~n", [F, Ff]),
    format("- Promocao ativa: ~w  -> multiplicador promocao: ~2f~n", [Ppromo, PromoF]),
    format("- Bonus por tempo (anos=~w): ~w~n", [A, BonusA]),
    format("- Indicacoes: ~w x ~w pontos = ~w~n", [I, Pind, PontosInd]),
    format("- Penalidades por reclamacoes: ~w reclamacoes x ~w = ~w~n", [R, PenalPor, PenalTotal]),
    format("- Calculo: Raw=~w | AfterPromo=~w | SumBonus=~w | FinalPontos=~w~n",
           [Raw, AfterPromo, Sum1 = (BonusA + PontosInd), FinalPts]),
    format("- Nivel resultante: ~w~n", [Nivel]),
    format("- Recomendacao (chave): ~w~n", [Recomp]).
