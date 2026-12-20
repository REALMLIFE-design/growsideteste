extends RefCounted
class_name PamonhaDoLaranja

## Fatia 366: a panela de pamonha que a vó do Levi deixa no fogo
## pro bico do laranja, comprada no celular por R$260: quem passa
## na boca leva a pamonha e cada bico rende a gorjeta da pamonha quente.

const PRECO_PAMONHA := 260
const GORJETA_POR_BICO := 12

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PAMONHA):
		return false
	comprada = true
	return true

static func prato_quente() -> int:
	if comprada:
		return GORJETA_POR_BICO
	return 0
