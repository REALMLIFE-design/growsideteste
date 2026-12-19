class_name BicoDeGaloDaAdega
extends RefCounted

## Fatia 2540: O bico de galo da adega, de ferro no barril, que serve a caçhaca no goto certo e nao deixa cair uma gota.

const PRECO_bicgalo := 6469
const GORJETA_bicgalo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bicgalo)
	comprada = true

static func gorjeta_bicgalo() -> int:
	return GORJETA_bicgalo if comprada else 0
