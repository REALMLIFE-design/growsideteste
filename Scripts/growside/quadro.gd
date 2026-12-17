extends RefCounted
class_name QuadroDoFundador

## Fatia 151: o quadro do fundador, comprado na Loja por R$300: a foto
## do Seu Baião novinho emoldurada, pendurada na parede da sede. A
## quadra olha, respeita e a fachada rende +R$3 limpos por minuto —
## retrato de quem construiu paga aluguel simbólico até hoje.

const PRECO_QUADRO := 300
const RENDA_EXTRA := 3

static var pendurado := false

static func comprar() -> bool:
	if pendurado:
		return false
	if not Grana.gastar(PRECO_QUADRO):
		return false
	pendurado = true
	return true

static func renda_extra() -> int:
	if pendurado:
		return RENDA_EXTRA
	return 0
