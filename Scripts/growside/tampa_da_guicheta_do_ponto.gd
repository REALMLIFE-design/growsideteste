class_name TampaDaGuichetaDoPonto
extends RefCounted

## Fatia 3382: A tampa de madeira da guicheta, que fecha a janelinha a noite e dorme junto com a linha.

const PRECO_TAMPAGUICHETA := 8995
const GORJETA_TAMPAGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPAGUICHETA)
	comprada = true

static func gorjeta_tampaguicheta() -> int:
	return GORJETA_TAMPAGUICHETA if comprada else 0
