class_name EstilingueDaEsquina
extends RefCounted

## Fatia 2004: o estilingue da esquina alvejou a manga do pé do vizinho com o estalo do elástico e a molecada que mirou o estilingue da esquina dividiu a fruta da sorte no meio e cada visita rendia prata

const PRECO_ESTILINGUE := 4861
const GORJETA_ESTILINGUE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESTILINGUE)
	comprada = true

static func gorjeta_estilingue() -> int:
	return GORJETA_ESTILINGUE if comprada else 0
