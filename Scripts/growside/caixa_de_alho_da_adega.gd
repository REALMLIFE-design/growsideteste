class_name CaixaDeAlhoDaAdega
extends RefCounted

## Fatia 2125: a caixa de alho da adega temperou a cozinha da semana com o cheiro forte de sempre e o fregues que descascou o alho da caixa de alho da adega e cada visita rendia prata

const PRECO_CAIXAALHO := 5224
const GORJETA_CAIXAALHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXAALHO)
	comprada = true

static func gorjeta_caixaalho() -> int:
	return GORJETA_CAIXAALHO if comprada else 0
