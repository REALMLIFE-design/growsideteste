class_name CovaDaAcerolaDoQuintal
extends RefCounted

## Fatia 3306: Cova da aceroleira no quintal, frutinha vermelha rica em vitamina C que o Levi come direto do pe.

const PRECO_COVAACEROLA := 8767
const GORJETA_COVAACEROLA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAACEROLA)
	comprada = true

static func gorjeta_covaacerola() -> int:
	return GORJETA_COVAACEROLA if comprada else 0
