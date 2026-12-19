class_name OmbroDoGarrafaoDoAdego
extends RefCounted

## Fatia 3330: O ombro largo do garrafa-o do adego, curva de vidro que segura a etiqueta escrita a mao.

const PRECO_OMBROGARRAFAO := 8839
const GORJETA_OMBROGARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_OMBROGARRAFAO)
	comprada = true

static func gorjeta_ombrogarrafao() -> int:
	return GORJETA_OMBROGARRAFAO if comprada else 0
