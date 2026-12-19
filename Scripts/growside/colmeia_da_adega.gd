class_name ColmeiaDaAdega
extends RefCounted

## Fatia 2390: Colmeia de abelhas no fundo da adega e cada visita rendia prata

const PRECO_colmeia := 6019
const GORJETA_colmeia := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_colmeia)
	comprada = true

static func gorjeta_colmeia() -> int:
	return GORJETA_colmeia if comprada else 0
