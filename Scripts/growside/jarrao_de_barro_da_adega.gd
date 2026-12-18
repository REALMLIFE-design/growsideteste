class_name JarraoDeBarroDaAdega
extends RefCounted

## Fatia 2605: jarrao de barro gelando agua no canto da adega

const PRECO_JARRAOBARRO := 6664
const GORJETA_JARRAOBARRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JARRAOBARRO)
	comprada = true

static func gorjeta_jarraobarro() -> int:
	return GORJETA_JARRAOBARRO if comprada else 0
