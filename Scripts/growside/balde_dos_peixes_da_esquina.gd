class_name BaldeDosPeixesDaEsquina
extends RefCounted

## Fatia 2774: o balde dos peixes da esquina chegava da madrugada do pescador com o peixe do dia e a visita que chegava cedo levava o peixe de primeira e cada visita rendia prata

const PRECO_BALDEPEIXE := 7171
const GORJETA_BALDEPEIXE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALDEPEIXE)
	comprada = true

static func gorjeta_baldepeixe() -> int:
	return GORJETA_BALDEPEIXE if comprada else 0
