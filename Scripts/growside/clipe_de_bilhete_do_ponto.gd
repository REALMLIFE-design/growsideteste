class_name ClipeDeBilheteDoPonto
extends RefCounted

## Fatia 1962: o clipe de bilhete do ponto prendia os recados do dia na borda do balcao e a visita que lia o clipe de bilhete do ponto nao esquecia o compromisso da semana e cada visita rendia prata

const PRECO_CLIPEBILHETE := 4735
const GORJETA_CLIPEBILHETE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CLIPEBILHETE)
	comprada = true

static func gorjeta_clipebilhete() -> int:
	return GORJETA_CLIPEBILHETE if comprada else 0
