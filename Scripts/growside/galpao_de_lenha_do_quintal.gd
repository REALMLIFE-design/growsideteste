class_name GalpaoDeLenhaDoQuintal
extends RefCounted

## Fatia 2446: O galpaozinho de lenha no fundo do quintal, empilhada em fileiras por tamanho, orgulho do vovo e aquecimento dos rodeios de inverno.

const PRECO_galpao := 6187
const GORJETA_galpao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_galpao)
	comprada = true

static func gorjeta_galpao() -> int:
	return GORJETA_galpao if comprada else 0
