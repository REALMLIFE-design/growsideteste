class_name MesinhaDeDoseDoBar
extends RefCounted

## Fatia 2453: A mesinha de dose de dois lugares no canto do bar, apelidada de consulado, onde as decisoes mais graves do bairro sao tomadas.

const PRECO_mesdose := 6208
const GORJETA_mesdose := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_mesdose)
	comprada = true

static func gorjeta_mesdose() -> int:
	return GORJETA_mesdose if comprada else 0
