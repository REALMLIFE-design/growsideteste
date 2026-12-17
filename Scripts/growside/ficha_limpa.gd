extends RefCounted
class_name FichaLimpa

## Fatia 233: a ficha limpa, comprada na Loja por R$240.
## Quem paga o Corredor dentro do prazo ganha nome na quebrada:
## cada pagamento em dia sobe o limite do empréstimo em +R$150,
## pra sempre.

const PRECO_FICHA := 240
const EXTRA_LIMITE := 150

static var comprada := false
static var pagamentos := 0

static func comprar() -> bool:
    if comprada:
        return false
    if not Grana.gastar(PRECO_FICHA):
        return false
    comprada = true
    return true

static func subir_limite(em_dia: bool) -> void:
    if comprada and em_dia:
        pagamentos += 1

static func limite_extra() -> int:
    return EXTRA_LIMITE * pagamentos
