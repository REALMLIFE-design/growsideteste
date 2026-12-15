extends RefCounted
class_name SabaoDaFaxina

## Fatia 229: o sabão de barra que o Nino leva pra faxina do ponto,
## comprado na Loja por R$220: ponto lavado que brilha chama menos
## atenção e o Dedé agradece — a faxina certa paga +R$15 sujo de
## bônus.

const PRECO_SABAO := 220
const BONUS_FAXINA := 15

static var comprada := false

static func comprar() -> bool:
    if comprada:
        return false
    if not Grana.gastar(PRECO_SABAO):
        return false
    comprada = true
    return true

static func bonus_extra(aprovado: bool) -> int:
    if comprada and aprovado:
        return BONUS_FAXINA
    return 0
