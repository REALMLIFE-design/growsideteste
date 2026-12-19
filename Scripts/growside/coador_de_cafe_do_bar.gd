class_name CoadorDeCafeDoBar
extends RefCounted

## Fatia 2088: o coador de cafe do bar pingou o cafe da madrugada com o pano escuro de sempre e o fregues que esperou o coador de cafe do bar encher a xicara e cada visita rendia prata

const PRECO_COADORCAFE := 5113
const GORJETA_COADORCAFE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COADORCAFE)
	comprada = true

static func gorjeta_coadorcafe() -> int:
	return GORJETA_COADORCAFE if comprada else 0
