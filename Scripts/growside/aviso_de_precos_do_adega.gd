class_name AvisoDePrecosDoAdega
extends RefCounted

## Fatia 3573: Aviso de Precos da Adega, O aviso de precos da adega avisava o preco antes do gole, sem surpresa na conta..

const PRECO_PRECOS := 9236
const GORJETA_PRECOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRECOS)
	comprada = true

static func gorjeta_precos() -> int:
	return GORJETA_PRECOS if comprada else 0
