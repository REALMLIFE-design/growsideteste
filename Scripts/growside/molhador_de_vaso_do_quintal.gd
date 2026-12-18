class_name MolhadorDeVasoDoQuintal
extends RefCounted

## Fatia 2556: O molhador de vaso do quintal, regador de bico comprido que rega as mudas e faz muita chuva fina de tardinha.

const PRECO_molhvaso := 6517
const GORJETA_molhvaso := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_molhvaso)
	comprada = true

static func gorjeta_molhvaso() -> int:
	return GORJETA_molhvaso if comprada else 0
