class_name CovaDaRabaneteDoQuintal
extends RefCounted

## Fatia 2906: a cova do rabanete do quintal nascia em trinta dias na semana da feira e a visita que colheu o rabanete da cova levou a salada colorida do almoco e cada visita rendia prata

const PRECO_COVARABANETE := 7567
const GORJETA_COVARABANETE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVARABANETE)
	comprada = true

static func gorjeta_covarabanete() -> int:
	return GORJETA_COVARABANETE if comprada else 0
