extends RefCounted
class_name PremioDaTemporada

## Fatia 242: o prêmio da temporada, comprado na Loja por R$250.
## Quadra dominada merece troféu: ao fechar a temporada, a
## quebrada junta a vaquinha e entrega +R$100 limpos pro Nino.

const PRECO_PREMIO := 250
const PREMIO := 100

static var comprada := false

static func comprar() -> bool:
    if comprada:
        return false
    if not Grana.gastar(PRECO_PREMIO):
        return false
    comprada = true
    return true

static func premio_extra() -> int:
    if comprada:
        return PREMIO
    return 0
