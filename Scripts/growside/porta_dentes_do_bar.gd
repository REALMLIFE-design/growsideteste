class_name PortaDentesDoBar
extends RefCounted

## Fatia 1303: o porta-dentes de porcelana atrás do balcão do bar guardava o dente de ouro do seu Zé e a história do dente rendia uma rodada inteira de conversa e cada visita rendia prata

const PRECO_DENTES := 2758
const GORJETA_DENTES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_DENTES)
	comprada = true

static func gorjeta_dentes() -> int:
	return GORJETA_DENTES if comprada else 0
