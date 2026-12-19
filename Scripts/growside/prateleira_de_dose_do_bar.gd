class_name PrateleiraDeDoseDoBar
extends RefCounted

## Fatia 2428: A prateleira de dose nivelada a olho pelo dono, onde cada garrafa tem seu lugar e nenhuma sai de linha nem no corre-corre.

const PRECO_pratedose := 6133
const GORJETA_pratedose := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pratedose)
	comprada = true

static func gorjeta_pratedose() -> int:
	return GORJETA_pratedose if comprada else 0
