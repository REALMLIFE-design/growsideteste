class_name CadernoDeContaDoBar
extends RefCounted

## Fatia 2568: O caderno de conta do bar, de lapis cabisbaixo, que guarda fiado de mes inteiro e nunca perde um nome.

const PRECO_cadconta := 6553
const GORJETA_cadconta := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cadconta)
	comprada = true

static func gorjeta_cadconta() -> int:
	return GORJETA_cadconta if comprada else 0
