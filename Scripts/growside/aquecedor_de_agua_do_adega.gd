class_name AquecedorDeAguaDoAdega
extends RefCounted

## Fatia 3871: Aquecedor de Agua da Adega, O aquecedor de agua da adega preparava agua quente para os produtos..

const PRECO_AQUECEDOR := 9534
const GORJETA_AQUECEDOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_AQUECEDOR)
	comprada = true

static func gorjeta_aquecedor() -> int:
	return GORJETA_AQUECEDOR if comprada else 0
