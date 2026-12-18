class_name EscadinhaDeBarDoBar
extends RefCounted

## Fatia 1383: a escadinha de dois degraus na porta do bar era o assento do observador da rua e a visita que sentava na escadinha contava os carros e a fofoca da tarde e cada visita rendia prata

const PRECO_ESCADINHA := 2998
const GORJETA_ESCADINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESCADINHA)
	comprada = true

static func gorjeta_escadinha() -> int:
	return GORJETA_ESCADINHA if comprada else 0
