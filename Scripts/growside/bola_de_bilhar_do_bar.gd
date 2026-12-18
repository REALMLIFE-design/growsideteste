class_name BolaDeBilharDoBar
extends RefCounted

## Fatia 1313: a bola oito encostada no balcão do bar era o trofeu da mesa de sinuca da noite e a visita que embolsava oito chamava a rodada e cada visita rendia prata

const PRECO_BOLA := 2788
const GORJETA_BOLA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BOLA)
	comprada = true

static func gorjeta_bola() -> int:
	return GORJETA_BOLA if comprada else 0
