extends RefCounted
class_name LuvinhaDoBico

## Fatia 225: a luvinha de borracha que o Levi calça pro bico de
## laranja, comprada na Loja por R$230: pacote não escorrega da mão
## suada — o laranja entregue certo paga +R$15 sujo de gorjeta do
## Dedé.

const PRECO_LUVINHA := 230
const GORJETA_EXTRA := 15

static var comprada := false

static func comprar() -> bool:
    if comprada:
        return false
    if not Grana.gastar(PRECO_LUVINHA):
        return false
    comprada = true
    return true

static func pagamento_extra(aprovado: bool) -> int:
    if comprada and aprovado:
        return GORJETA_EXTRA
    return 0
