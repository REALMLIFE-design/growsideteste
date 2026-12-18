class_name FerroDePassarDoPonto
extends RefCounted

## Fatia 1312: o ferro de carvão no canto do ponto passava a camisa do fregues apressado e quem saia arrumado pra entrevista voltava com a boa notícia e cada visita rendia prata

const PRECO_FERRO := 2785
const GORJETA_FERRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FERRO)
	comprada = true

static func gorjeta_ferro() -> int:
	return GORJETA_FERRO if comprada else 0
