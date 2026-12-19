class_name SinoDaGuichetaDoPonto
extends RefCounted

## Fatia 2837: o sino da guicheta do ponto tocava uma badalada curta pra chamar a fila e a visita que ouvia o sino da guicheta era o proximo da vez e cada visita rendia prata

const PRECO_SINO := 7360
const GORJETA_SINO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SINO)
	comprada = true

static func gorjeta_sino() -> int:
	return GORJETA_SINO if comprada else 0
