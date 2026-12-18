class_name QuadroDeTimesDoBar
extends RefCounted

## Fatia 2528: O quadro de times do bar, com foto amarelada do campeonato de 78, onde o time da rua e eterno campeao.

const PRECO_quadtimes := 6433
const GORJETA_quadtimes := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_quadtimes)
	comprada = true

static func gorjeta_quadtimes() -> int:
	return GORJETA_quadtimes if comprada else 0
