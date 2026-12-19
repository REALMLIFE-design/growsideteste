class_name BandejaDeCopoDoBar
extends RefCounted

## Fatia 2468: A bandeja de copo do bar, com o copo torto de sempre que so o dono sabe servir sem derramar uma gota pelo caminho.

const PRECO_bandcopo := 6253
const GORJETA_bandcopo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bandcopo)
	comprada = true

static func gorjeta_bandcopo() -> int:
	return GORJETA_bandcopo if comprada else 0
