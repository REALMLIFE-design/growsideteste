class_name PrateleiraDePimentaDaAdega
extends RefCounted

## Fatia 2625: prateleira com potezinhos de pimenta malagueta da adega

const PRECO_PRATPIMENTA := 6724
const GORJETA_PRATPIMENTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATPIMENTA)
	comprada = true

static func gorjeta_pratpimenta() -> int:
	return GORJETA_PRATPIMENTA if comprada else 0
