class_name TanqueDeRoupaDoQuintal
extends RefCounted

## Fatia 1436: o tanque de cimento no quintal era a lavanderia da casa e a visita que ouvia o atrito da tabua sabia que a semana tava em dia e cada visita rendia prata

const PRECO_tanqueroupa := 3157
const GORJETA_tanqueroupa := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tanqueroupa)
	comprada = true

static func gorjeta_tanqueroupa() -> int:
	return GORJETA_tanqueroupa if comprada else 0
