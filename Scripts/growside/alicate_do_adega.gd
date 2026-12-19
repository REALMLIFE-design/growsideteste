class_name AlicateDoAdega
extends RefCounted

## Fatia 3616: Alicate da Adega, O alicate da adega abria as garrafas velhas sem quebrar a rolha..

const PRECO_ALICATE := 9279
const GORJETA_ALICATE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ALICATE)
	comprada = true

static func gorjeta_alicate() -> int:
	return GORJETA_ALICATE if comprada else 0
