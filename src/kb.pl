% kb.pl
% recompensas, faixas e parametros

% recompensas
recompensa(desenho_desconto, "Cupom 5%% off proxima compra").
recompensa(cashback_pequeno, "Cashback 2%% na proxima compra").
recompensa(desconto_medio, "Cupom 10%% off").
recompensa(pontos_bonus, "Pontos bonus X2 na proxima compra").
recompensa(voucher_grande, "Voucher R$100 ou equivalente").
recompensa(experiencia_premium, "Acesso a evento exclusivo / brinde premium").

% limites de pontos
nivel_threshold(bronze, 0, 999).
nivel_threshold(prata, 1000, 2999).
nivel_threshold(ouro, 3000, 6999).
nivel_threshold(diamante, 7000, 999999).

% fatores x pesos

% pontos por real gasto
pontos_por_real(1).

% multiplicador compras x mes
frequencia_factor(0, 0.5).
frequencia_factor(1, 0.8).
frequencia_factor(2, 1.0).
frequencia_factor(3, 1.2).
frequencia_factor(4, 1.5).

% bonus por anos de cliente
anos_bonus(0, 0).
anos_bonus(1, 50).
anos_bonus(2, 120).
anos_bonus(3, 300).
anos_bonus(5, 800).

% pontos por indicacao
pontos_por_indicacao(200).

% multiplicador promocao ativa
promocao_factor(sim, 1.25).
promocao_factor(nao, 1.00).

% penalidade por reclamacoes
penalidade_por_reclamacao(100).

% recomendacao por nivel
recomendacao_por_nivel(bronze, cashback_pequeno).
recomendacao_por_nivel(prata, desconto_medio).
recomendacao_por_nivel(ouro, pontos_bonus).
recomendacao_por_nivel(diamante, experiencia_premium).
