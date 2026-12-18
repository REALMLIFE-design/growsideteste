class_name CofreDeFerrolhoDoBar
extends RefCounted

## Fatia 2463: O cofre de ferrolho embaixo do balcao do bar, que o dono abre de madrugada contando nota nota antes de apagar a luz.

const PRECO_cofferrolho := 6238
const GORJETA_cofferrolho := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cofferrolho)
	comprada = true

static func gorjeta_cofferrolho() -> int:
	return GORJETA_cofferrolho if comprada else 0
