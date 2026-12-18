class_name CofreDaAdega
extends RefCounted

## Fatia 2665: o cofre da adega embaixo do balcao, guardava a caderneta de fiado e a confianca da vizinhanca

const PRECO_COFRE := 6844
const GORJETA_COFRE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COFRE)
	comprada = true

static func gorjeta_cofre() -> int:
	return GORJETA_COFRE if comprada else 0
