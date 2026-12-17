extends RefCounted
class_name LampiaoDoBaile

## Fatia 383: o lampião de luz quente que balança no fio em cima
## da pista, comprado no celular por R$240: venda fechada sob a luz
## do lampião tem cara de negócio bom e rende a gorjeta da pista.

const PRECO_LAMPIAO := 240
const GORJETA_PISTA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LAMPIAO):
		return false
	comprada = true
	return true

static func gorjeta_pista() -> int:
	if comprada:
		return GORJETA_PISTA
	return 0
