extends RefCounted
class_name CampainhaDoSino

## Fatia 239: a campainha do sino, comprada na Loja por R$240.
## O segundo sininho na porta grita junto: sobe +10% a chance de
## cada venda do ponto vir venda dupla — o fregues de tras nem
## termina de entrar e ja leva o dele.

const PRECO_CAMPAINHA := 240
const CHANCE_EXTRA := 0.10

static var comprada := false

static func comprar() -> bool:
    if comprada:
        return false
    if not Grana.gastar(PRECO_CAMPAINHA):
        return false
    comprada = true
    return true

static func chance_extra() -> float:
    if comprada:
        return CHANCE_EXTRA
    return 0.0
