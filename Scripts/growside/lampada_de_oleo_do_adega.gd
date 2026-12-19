class_name LampadaDeOleoDoAdega
extends RefCounted

## Fatia 3590: Lampada de Oleo da Adega, A lampada de oleo da adega iluminava as garrafas mais velhas da colecao..

const PRECO_OLEO := 9253
const GORJETA_OLEO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_OLEO)
	comprada = true

static func gorjeta_oleo() -> int:
	return GORJETA_OLEO if comprada else 0
