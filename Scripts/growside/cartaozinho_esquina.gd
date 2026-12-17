extends RefCounted
class_name CartaozinhoDaEsquina

## Fatia 380: o cartãozinho de papel kraft que o Nino desenha à
## mão pra cliente fiel da esquina, comprado no celular por R$240:
## oferta fechada ganha cartãozinho com desenho e rende a gorjeta
## do cliente que volta sempre.

const PRECO_CARTAOZINHO := 240
const GORJETA_FIEL := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CARTAOZINHO):
		return false
	comprada = true
	return true

static func gorjeta_fiel() -> int:
	if comprada:
		return GORJETA_FIEL
	return 0
