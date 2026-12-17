class_name RecoRecoDaRifa
extends RefCounted

const PRECO_RECO_RECO := 1960
const GORJETA_RECO_RECO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RECO_RECO)
	comprada = true

static func gorjeta_reco_reco() -> int:
	return GORJETA_RECO_RECO if comprada else 0
