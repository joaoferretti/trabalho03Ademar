# 🌱 Programa de Fidelidade — Sistema Especialista em Prolog

## 🎯 Visão Geral
Sistema especialista desenvolvido em **SWI-Prolog** que calcula a pontuação de um cliente e recomenda recompensas com base em:
- 💰 Gasto total (em R$)
- 🛍️ Frequência de compras (vezes/mês)
- ⏳ Tempo como cliente (em anos)
- 👥 Indicações realizadas
- 🎉 Participação em promoções
- ⚠️ Reclamações recentes

O sistema utiliza fatos, regras e inferências para determinar o **nível de fidelidade (bronze, prata, ouro, diamante)** e sugerir uma **recompensa personalizada**.

---

## 🧩 Estrutura do Projeto

programa_fidelidade/
src/
main.pl % menu principal e orquestração
kb.pl % base de conhecimento (fatos e parâmetros)
rules.pl % regras de cálculo e inferência
ui.pl % interface de perguntas e entrada de dados
explain.pl % geração de explicação detalhada
README.md % instruções e documentação


---

## ⚙️ Instalação (Windows)

1. Baixe e instale o **SWI-Prolog**:
   👉 [https://www.swi-prolog.org/download/stable](https://www.swi-prolog.org/download/stable)
2. (Opcional) Instale o **Visual Studio Code** e a extensão *Prolog (Jan Wielemaker)*.
3. No VS Code, abra o terminal integrado e navegue até o diretório do projeto:
   ```bash
   cd caminho/para/programa_fidelidade/src

Execute o Prolog:

swipl
?- ['main.pl'].
?- start.

🧠 Exemplo de Execução

Entradas:

Gasto total: 1500.50
Frequência de compras: 3
Anos como cliente: 2
Indicações realizadas: 1
Participou de promoção (ativa): s
Reclamações recentes: 0


[Explicacao]
- Gasto (R$): 1500  | Pontos por real: 1  -> Pontos_gasto: 1500
- Frequência (compras/mês): 3  -> multiplicador: 1.20
- Promoção ativa: sim  -> multiplicador: 1.25
- Bônus por tempo (anos=2): 120
- Indicações: 1 x 200 = 200
- Penalidades por reclamações: 0
- Calculo: Raw=1800 | AfterPromo=2250 | SumBonus=2570 | FinalPontos=2570
- Nível resultante: ouro
- Recomendação: pontos_bonus

RESULTADO: resultado(nivel(ouro), pontos(2570), recomendacao(pontos_bonus))

🧾 Como Funciona

O usuário informa dados sobre o cliente.

O sistema gera fatos dinâmicos (obs/1) com assertz/1.

As regras em rules.pl calculam pontos totais aplicando:

multiplicadores (frequência, promoções),

bônus (tempo e indicações),

penalidades (reclamações).

A função meta/1 deriva o nível e a recompensa final.

explain.pl imprime a trilha de raciocínio, mostrando como o resultado foi obtido.

📸 Evidência (Teste E2E)

O teste ponta-a-ponta deve conter:

Contexto do cenário testado (1 parágrafo)

Passo a passo numerado (entradas e respostas)

Prints de tela mostrando execução no SWI-Prolog

Conclusão (o que foi validado e limites do modelo)

👨‍💻 Desenvolvido por

João Ferretti (GitHub @joaoferretti)
Disciplina: Linguagem de Programação e Paradigmas — Programação Lógica
Professor: Esp. Ademar Perfoll Junior
