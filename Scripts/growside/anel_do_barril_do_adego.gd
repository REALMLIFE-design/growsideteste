class_name AnelDoBarrilDoAdego
extends RefCounted

## Fatia 3250: anel de borracha que veda a tampa do barril entre uma ronda

const PRECO_ANELBARRIL := 8599
const GORJETA_ANELBARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ANELBARRIL)
	comprada = true

static func gorjeta_anelbarril() -> int:
	return GORJETA_ANELBARRIL if comprada else 0
