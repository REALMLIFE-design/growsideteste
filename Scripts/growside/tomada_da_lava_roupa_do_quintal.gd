class_name TomadaDaLavaRoupaDoQuintal
extends RefCounted

## Fatia 1936: a tomada da lava-roupa do quintal alimentava o tanquinho de domingo pela manhã e a visita que espremia na tomada da lava-roupa do quintal esperava a vez com o balde no pé e cada visita rendia prata

const PRECO_tomadalavaroupa := 4657
const GORJETA_tomadalavaroupa := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tomadalavaroupa)
	comprada = true

static func gorjeta_tomadalavaroupa() -> int:
	return GORJETA_tomadalavaroupa if comprada else 0
