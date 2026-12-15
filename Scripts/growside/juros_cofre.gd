extends RefCounted
class_name CofreQueRende

## Fatia 232: o juros do cofre, comprado na Loja por R$230.
## Grana parada no cofre passa a fechar negocio: cada venda do
## ponto rende +R$2 de juros da quebrada enquanto o cofre tiver
## grana guardada.

const PRECO_JUROS := 230
const JUROS_VENDA := 2

static var comprada := false

static func comprar() -> bool:
    if comprada:
        return false
    if not Grana.gastar(PRECO_JUROS):
        return false
    comprada = true
    return true

static func juros_extra() -> int:
    if comprada and CofreDoPonto.valor > 0:
        return JUROS_VENDA
    return 0
