class_name CovaDaCenouraNovaDoQuintal
extends RefCounted

## Fatia 3061: a cova da cenoura nova do quintal mostrou a folha rendada na terra arejada da semana e a visita que puxou a cenoura nova da cova levou o laranja da sopa inteira e cada visita rendia prata

const PRECO_COVACENOURANOVA := 8032
const GORJETA_COVACENOURANOVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVACENOURANOVA)
	comprada = true

static func gorjeta_covacenouranova() -> int:
	return GORJETA_COVACENOURANOVA if comprada else 0
