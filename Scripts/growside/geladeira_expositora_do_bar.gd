class_name GeladeiraExpositoraDoBar
extends RefCounted

## Fatia 2648: a geladeira expositora do bar de vidro embaçado, fileira de ceva gelada que era a vitrine da felicidade

const PRECO_GELEXPO := 6793
const GORJETA_GELEXPO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GELEXPO)
	comprada = true

static func gorjeta_gelexpo() -> int:
	return GORJETA_GELEXPO if comprada else 0
