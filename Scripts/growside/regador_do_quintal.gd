class_name RegadorDoQuintal
extends RefCounted

## Fatia 1291: o regador de latinha furada no quintal molhava as mudas na hora certa e a visita que chegava regava uma planta e se sentia dona de um canto e cada visita rendia prata

const PRECO_REGADOR := 2722
const GORJETA_REGADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_REGADOR)
	comprada = true

static func gorjeta_regador() -> int:
	return GORJETA_REGADOR if comprada else 0
