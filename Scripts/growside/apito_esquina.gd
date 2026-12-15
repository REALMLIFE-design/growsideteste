extends RefCounted
class_name ApitoDaEsquina

## Fatia 245: o apito da esquina, comprado na Loja por R$230.
## Venda tremida de madrugada rende mais: na madrugada o fregues
## nem discute, leva na duvida e paga a diferença — a tremida da
## madrugada paga +R$10 de resenha.

const PRECO_APITO := 230
const RESENHA_NOITE := 10

static var comprada := false

static func comprar() -> bool:
    if comprada:
        return false
    if not Grana.gastar(PRECO_APITO):
        return false
    comprada = true
    return true

static func resenha_noite() -> int:
    if comprada and TurnosDaCidade.noite:
        return RESENHA_NOITE
    return 0
