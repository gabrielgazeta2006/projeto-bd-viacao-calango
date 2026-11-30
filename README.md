# Projeto Lógico de Banco de Dados - Viação Calango 



1. **Gestão de Frota e Manutenção:** Ônibus possuem capacidades específicas (23, 28 ou 32 lugares) e tipos (Leito, Semi-leito, Executivo). O sistema controla a quilometragem e exige revisão a cada 10.000 km rodados, não alocando veículos pendentes de revisão.
2. **Jornada de Motoristas:** Um motorista não pode dirigir ininterruptamente por mais de 6 horas ou 400 km. O sistema gerencia as trocas de motoristas nas paradas da rota.
3. **Precificação Dinâmica:** O valor das passagens varia de acordo com o tipo de ônibus, trecho escolhido (percurso completo ou parcial), tempo de antecedência da compra e promoções.
4. **Alocação de Assentos:** Passageiros podem embarcar e desembarcar em diferentes paradas da rota. O sistema gerencia os espaços vazios, otimizando a alocação de poltronas por trechos.
5. **Canais de Venda:** Pagamentos aceitos via internet (cartão) ou nos guichês físicos (dinheiro/cartão) operados por funcionários.

---

## Diagrama Entidade-Relacionamento (Visual)

O diagrama abaixo foi gerado em Mermaid e mapeia todas as entidades, chaves e cardinalidades do sistema.

```mermaid
erDiagram
    ONIBUS ||--o{ REVISAO : "possui"
    ONIBUS ||--o{ VIAGEM : "alocado para"
    MOTORISTA ||--o{ ALOCACAO_MOTORISTA : "realiza"
    ROTA ||--|{ TRECHO_ROTA : "dividida em"
    ROTA ||--o{ VIAGEM : "percorrida em"
    PARADA ||--o{ TRECHO_ROTA : "ponto origem/destino"
    PARADA ||--o{ ALOCACAO_MOTORISTA : "assume/entrega veiculo"
    PARADA ||--o{ PASSAGEM : "ponto embarque/desembarque"
    VIAGEM ||--|{ ALOCACAO_MOTORISTA : "fragmentada por"
    VIAGEM ||--o{ PASSAGEM : "contem"
    PASSAGEIRO ||--o{ PASSAGEM : "compra"
    FUNCIONARIO_GUICHE ||--o{ PASSAGEM : "vende"
    TARIFA_PRECO ||--o{ PASSAGEM : "define valor de"

    ONIBUS {
        int id_onibus PK
        string tipo_onibus "Leito, Semi, Executivo"
        int capacidade_lugares "23, 28, 32"
        int quilometragem_atual
        int km_ultima_revisao
    }

    REVISAO {
        int id_revisao PK
        date data_revisao
        int quilometragem_momento
        int id_onibus FK
    }

    MOTORISTA {
        int id_motorista PK
        string nome
        string cnh
    }

    ROTA {
        int id_rota PK
        string nome_descricao
    }

    PARADA {
        int id_parada PK
        string nome_local
        boolean eh_ponto_troca_motorista
    }

    TRECHO_ROTA {
        int id_rota FK
        int id_parada_origem FK
        int id_parada_destino FK
        int ordem_trecho
        float distancia_km
        float tempo_estimado_horas
    }

    VIAGEM {
        int id_viagem PK
        datetime data_hora_saida
        int id_rota FK
        int id_onibus FK
    }

    ALOCACAO_MOTORISTA {
        int id_alocacao PK
        float horas_conducao_prevista
        float km_conducao_prevista
        int id_viagem FK
        int id_motorista FK
        int id_parada_assuncao FK
        int id_parada_entrega FK
    }

    PASSAGEIRO {
        int id_passageiro PK
        string nome
        string cpf
        string email
        string senha_acesso
    }

    FUNCIONARIO_GUICHE {
        int id_funcionario PK
        string nome
        string local_rodoviaria
    }

    TARIFA_PRECO {
        int id_tarifa PK
        string tipo_onibus
        boolean exige_percurso_completo
        int antecedencia_minima_dias
        decimal valor_parametrizado
    }

    PASSAGEM {
        int id_passagem PK
        datetime data_hora_compra
        int poltrona
        string canal_venda "Internet, Guiche"
        string forma_pagamento "Dinheiro, Cartao"
        decimal valor_final
        int id_viagem FK
        int id_passageiro FK
        int id_funcionario FK "Nulo se via Internet"
        int id_parada_embarque FK
        int id_parada_desembarque FK
    }
