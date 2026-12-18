class_name JardineiraDoQuintal
extends RefCounted

## Fatia 1361: a jardineira de barro na janela do quintal criava a flor da sogra com orgulho e a visita que elogiava a flor levava um galhinho pra mudar de vida e cada visita rendia prata

const PRECO_JARDINEIRA := 2932
const GORJETA_JARDINEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JARDINEIRA)
	comprada = true

static func gorjeta_jardineira() -> int:
	return GORJETA_JARDINEIRA if comprada else 0
