class_name CordaoDePapelDoPonto
extends RefCounted

## Fatia 2762: o cordao de papel do ponto pendurava os bilhetes de encomenda na portinhola e a visita que puxava o bilhete do cordao levava o recado da encomenda e cada visita rendia prata

const PRECO_CORDAOPAPEL := 7135
const GORJETA_CORDAOPAPEL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CORDAOPAPEL)
	comprada = true

static func gorjeta_cordaopapel() -> int:
	return GORJETA_CORDAOPAPEL if comprada else 0
