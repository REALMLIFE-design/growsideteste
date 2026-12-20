extends RefCounted
class_name SeloDoFregues

## Fatia 212: o selo do fregues, comprado na Loja por R$210: o selo
## dourado que o Levi cola no cartão de pontos da esquina — junto
## com o carimbo do bairro, a gorjeta do fregues fiel paga R$5 a
## mais ainda. Ponto carimbado, cliente de volta.

const PRECO_SELO := 210
const BONUS_EXTRA := 5

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_SELO):
		return false
	comprada = true
	return true

static func bonus_extra() -> int:
	if comprada:
		return BONUS_EXTRA
	return 0
