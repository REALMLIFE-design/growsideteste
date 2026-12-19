class_name CoretoDaEsquina
extends RefCounted

## Fatia 1634: o coreto da esquina recebia o violeiro da festa da praça e a visita que ouvia o coreto tocar puxava a roda de samba da rua e cada visita rendia prata

const PRECO_coreto := 3751
const GORJETA_coreto := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_coreto)
	comprada = true

static func gorjeta_coreto() -> int:
	return GORJETA_coreto if comprada else 0
