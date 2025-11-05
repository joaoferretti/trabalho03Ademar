% main.pl
:- ["kb.pl","rules.pl","ui.pl","explain.pl"].

start :-
    banner,
    menu.

banner :-
    format("~n=== Programa de Fidelidade===~n"),
    format("Desenvolvido por: Joao Ferretti (@joaoferretti)~n~n").

menu :-
    format("1) Executar calculo de pontos / recomendacao~n2) Limpar observacoes (reset)~n3) Sair~n> "),
    read(Opt),
    ( Opt = 1 -> run_case, menu
    ; Opt = 2 -> cleanup, format("Observacoes limpas.~n~n"), menu
    ; Opt = 3 -> format("Saindo...~n")
    ; format("Opcao invalida.~n"), menu ).

run_case :-
    coletar_observacoes,
    ( meta(Result) ->
        explicar(Result),
        format("~nRESULTADO: ~w~n~n", [Result])
    ; format("~nNao foi possivel concluir o calculo. Verifique as respostas.~n~n")
    ),
    true.
