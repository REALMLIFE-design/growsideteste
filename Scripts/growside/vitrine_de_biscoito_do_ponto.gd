class_name VitrineDeBiscoitoDoPonto
extends RefCounted

## Fatia 2537: A vitrine de biscoito do ponto, de vidro e lata, com sequilha e casadinho que o cliente come antes de pagar.

const PRECO_vitbiscoito := 6460
const GORJETA_vitbiscoito := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_vitbiscoito)
	comprada = true

static func gorjeta_vitbiscoito() -> int:
	return GORJETA_vitbiscoito if comprada else 0
