extends RefCounted
class_name AguaDoZelador

## Fatia 228: a garrafa de agua que o Levi leva pro zelador do predio,
## comprada na Loja por R$220: servico feito com cortesia rende
## gorjeta — o zelador entregue certo paga +R$20 de gratidao do
## sindicato.

const PRECO_AGUA := 220
const GORJETA_EXTRA := 20

static var comprada := false

static func comprar() -> bool:
    if comprada:
        return false
    if not Grana.gastar(PRECO_AGUA):
        return false
    comprada = true
    return true

static func gorjeta_extra() -> int:
    if comprada:
        return GORJETA_EXTRA
    return 0
