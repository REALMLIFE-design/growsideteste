class_name PaninhoDoFiltroDoAdego
extends RefCounted

## Fatia 2910: o paninho do filtro do adego de pano de prato velho cobria o coador da manha e a visita que viu o paninho do filtro dobrado sabia que o café tava por vir e cada visita rendia prata

const PRECO_PANINHOFILTRO := 7579
const GORJETA_PANINHOFILTRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PANINHOFILTRO)
	comprada = true

static func gorjeta_paninhofiltro() -> int:
	return GORJETA_PANINHOFILTRO if comprada else 0
