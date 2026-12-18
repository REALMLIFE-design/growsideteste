class_name TapeteDeRetalhoDaAdega
extends RefCounted

## Fatia 1475: o tapete de retalho costurado pela dona da adega coloria o chão de barro e a visita que entrava no tapete de retalho já ouvia a história de cada pano e cada visita rendia prata

const PRECO_tapeteretalho := 3274
const GORJETA_tapeteretalho := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tapeteretalho)
	comprada = true

static func gorjeta_tapeteretalho() -> int:
	return GORJETA_tapeteretalho if comprada else 0
