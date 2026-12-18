class_name CovaDaMexericaDoQuintal
extends RefCounted

## Fatia 3261: mexericas do quintal que a menina troca por bala na esquina

const PRECO_COVAMEXERICA := 8632
const GORJETA_COVAMEXERICA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAMEXERICA)
	comprada = true

static func gorjeta_covamexerica() -> int:
	return GORJETA_COVAMEXERICA if comprada else 0
