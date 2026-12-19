class_name ArmarioDeVinhosDoAdega
extends RefCounted

## Fatia 3821: Armario de Vinhos da Adega, O armario de vinhos da adega guardava as garrafas da colecao da dona..

const PRECO_VINHOS := 9484
const GORJETA_VINHOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VINHOS)
	comprada = true

static func gorjeta_vinhos() -> int:
	return GORJETA_VINHOS if comprada else 0
