class_name GavetaDeCharutosDaAdega
extends RefCounted

## Fatia 1920: a gaveta de charutos da adega guardava o fumo do santo do cheiro forte no fundo do balcão e o fregues que abria a gaveta de charutos da adega escolhia o palito com respeito e cada visita rendia prata

const PRECO_gavetacharutos := 4609
const GORJETA_gavetacharutos := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_gavetacharutos)
	comprada = true

static func gorjeta_gavetacharutos() -> int:
	return GORJETA_gavetacharutos if comprada else 0
