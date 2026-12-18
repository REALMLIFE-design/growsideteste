class_name PortaChavesDoPonto
extends RefCounted

## Fatia 1992: o porta chaves do ponto pendurava o molho do fundo com o gancho de cortiça e a visita que devolveu o molde no porta chaves do ponto ganhou a confiança do dono e cada visita rendia prata

const PRECO_PORTACHAVES := 4825
const GORJETA_PORTACHAVES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTACHAVES)
	comprada = true

static func gorjeta_portachaves() -> int:
	return GORJETA_PORTACHAVES if comprada else 0
