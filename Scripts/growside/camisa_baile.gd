extends RefCounted
class_name CamisaDoBaile

## Fatia 240: a camisa do baile, comprada na Loja por R$230.
## Chegar no baile de camisa nova chama atenção da galera: cada
## entrada paga no baile sobe +1 de reputação da Clientela —
## nome na rua vale mais que grana no bolso.

const PRECO_CAMISA := 230
const FAMA_POR_ENTRADA := 1

static var comprada := false

static func comprar() -> bool:
    if comprada:
        return false
    if not Grana.gastar(PRECO_CAMISA):
        return false
    comprada = true
    return true

static func fama_extra() -> int:
    if comprada:
        return FAMA_POR_ENTRADA
    return 0
