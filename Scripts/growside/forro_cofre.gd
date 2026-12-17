extends RefCounted
class_name ForroDoCofre

## Fatia 390: o forro de flanela que a vó costura no fundo do cofre
## do ponto, comprado no celular por R$210: moeda caindo no forro
## não cantarola nada e a guardada rende a gorjeta do silêncio.

const PRECO_FORRO := 210
const GORJETA_SILENCIO := 8

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FORRO):
		return false
	comprada = true
	return true

static func silencio_moeda() -> int:
	if comprada:
		return GORJETA_SILENCIO
	return 0
