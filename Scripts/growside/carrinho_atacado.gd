extends RefCounted
class_name CarrinhoDoAtacado

## Fatia 241: o carrinho do atacado, comprado na Loja por R$260.
## Carrinho de feira pra carregar o lote: com o carrinho, o
## grande cliente leva lote menor e ainda fecha negocio — o
## lote mínimo do atacado cai de 20 pra 15 unidades.

const PRECO_CARRINHO := 260
const LOTE_MINIMO_EXTRA := 5

static var comprada := false

static func comprar() -> bool:
    if comprada:
        return false
    if not Grana.gastar(PRECO_CARRINHO):
        return false
    comprada = true
    return true

static func lote_minimo_extra() -> int:
    if comprada:
        return LOTE_MINIMO_EXTRA
    return 0
