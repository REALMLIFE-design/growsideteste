class_name PosteDaRuaDaEsquina
extends RefCounted

## Fatia 1484: o poste da rua na esquina acendia a lâmpada de vapor e a visita que ficava debaixo do poste virava figura da noite da vila e cada visita rendia prata

const PRECO_posterua := 3301
const GORJETA_posterua := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_posterua)
	comprada = true

static func gorjeta_posterua() -> int:
	return GORJETA_posterua if comprada else 0
