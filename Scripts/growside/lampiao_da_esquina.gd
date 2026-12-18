class_name LampiãoDaEsquina
extends RefCounted

## Fatia 1429: o lampião de vidro na esquina acendia antes do anoitecer e a visita que voltava tarde via a luz daqui da outra ponta da rua e apressava o passo e cada visita rendia prata

const PRECO_lampiao := 3136
const GORJETA_lampiao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_lampiao)
	comprada = true

static func gorjeta_lampiao() -> int:
	return GORJETA_lampiao if comprada else 0
