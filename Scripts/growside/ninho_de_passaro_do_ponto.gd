class_name NinhoDePássaroDoPonto
extends RefCounted

## Fatia 1497: o ninho no beiral do ponto virou endereço do bem-te-vi e a visita que ouvia o bem-te-vi cantando no ninho dizia que era sinal de dia bom e cada visita rendia prata

const PRECO_ninho := 3340
const GORJETA_ninho := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ninho)
	comprada = true

static func gorjeta_ninho() -> int:
	return GORJETA_ninho if comprada else 0
