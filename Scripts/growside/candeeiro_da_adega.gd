class_name CandeeiroDaAdega
extends RefCounted

## Fatia 2565: O candeeiro da adega, de querosene e vidro fumado, que ilumina a mesa e o segredo por cima dela.

const PRECO_candeeiro := 6544
const GORJETA_candeeiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_candeeiro)
	comprada = true

static func gorjeta_candeeiro() -> int:
	return GORJETA_candeeiro if comprada else 0
