class_name VedanteDoGarrafaoDoAdego
extends RefCounted

## Fatia 3395: O vedante de cera vermelha do garrafao, que o adego derrete no fogo e sela rezando baixinho.

const PRECO_VEDANTEGARRAFAO := 9034
const GORJETA_VEDANTEGARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VEDANTEGARRAFAO)
	comprada = true

static func gorjeta_vedantegarrafao() -> int:
	return GORJETA_VEDANTEGARRAFAO if comprada else 0
