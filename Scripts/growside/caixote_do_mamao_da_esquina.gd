class_name CaixoteDoMamaoDaEsquina
extends RefCounted

## Fatia 3089: o caixote do mamao da esquina amadurecia na sombra da carroça ao longo do dia e a visita que apertou do caixote do mamao acertou a fruta doce da tarde e cada visita rendia prata

const PRECO_CAIXOTEMAMAO := 8116
const GORJETA_CAIXOTEMAMAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXOTEMAMAO)
	comprada = true

static func gorjeta_caixotemamao() -> int:
	return GORJETA_CAIXOTEMAMAO if comprada else 0
