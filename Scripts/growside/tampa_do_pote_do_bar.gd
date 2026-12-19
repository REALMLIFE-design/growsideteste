class_name TampaDoPoteDoBar
extends RefCounted

## Fatia 3407: Tampa do pote, a tampa de rosca do pote de azeitona que fecha o petisco da roda e rende conversa de bar.

const PRECO_TAMPAPOTE := 9070
const GORJETA_TAMPAPOTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPAPOTE)
	comprada = true

static func gorjeta_tampapote() -> int:
	return GORJETA_TAMPAPOTE if comprada else 0
