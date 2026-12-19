class_name SaboneteDeLimpezaDoBar
extends RefCounted

## Fatia 3813: Sabonete de Limpeza do Bar, O sabonete de limpeza do bar limpava as maos da visita antes do prato..

const PRECO_LIMPEZA := 9476
const GORJETA_LIMPEZA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIMPEZA)
	comprada = true

static func gorjeta_limpeza() -> int:
	return GORJETA_LIMPEZA if comprada else 0
