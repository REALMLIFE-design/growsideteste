class_name BerimbauDoPonto
extends RefCounted

## Fatia 2412: O berimbau encostado na parede do ponto, que o mestre capoeirista da rua toca nas tardes de domingo e a freguesia bate palma.

const PRECO_berimbau := 6085
const GORJETA_berimbau := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_berimbau)
	comprada = true

static func gorjeta_berimbau() -> int:
	return GORJETA_berimbau if comprada else 0
