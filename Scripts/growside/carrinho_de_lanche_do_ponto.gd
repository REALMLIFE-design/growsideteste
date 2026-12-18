class_name CarrinhoDeLancheDoPonto
extends RefCounted

## Fatia 3142: o carrinho de lanche do ponto de roda chiada parou na esquina do fim da tarde com o lanche quente da noite e a visita que comprou no carrinho de lanche sentou no meio fio pra comer e cada visita rendia prata

const PRECO_CARRINHOLANCHE := 8275
const GORJETA_CARRINHOLANCHE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CARRINHOLANCHE)
	comprada = true

static func gorjeta_carrinholanche() -> int:
	return GORJETA_CARRINHOLANCHE if comprada else 0
