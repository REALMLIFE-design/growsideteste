extends RefCounted
class_name CarimboDoBairro

## Fatia 158: o carimbo do bairro, comprado na Loja por R$250: o
## carimbo da associação de moradores que sela o cartão fidelidade
## da esquina. Cartão carimbado é cartão oficial — a gorjeta do
## freguês fiel sai R$70 em vez de R$40. A associação não vê um
## centavo, mas a rua respeita quem tem carimbo.

const PRECO_CARIMBO := 250
const GORJETA_EXTRA := 30

static var carimbado := false

static func comprar() -> bool:
	if carimbado:
		return false
	if not Grana.gastar(PRECO_CARIMBO):
		return false
	carimbado = true
	return true

static func gorjeta_extra() -> int:
	if carimbado:
		return GORJETA_EXTRA
	return 0
