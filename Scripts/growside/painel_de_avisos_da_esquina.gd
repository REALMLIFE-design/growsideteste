class_name PainelDeAvisosDaEsquina
extends RefCounted

## Fatia 3885: Painel de Avisos da Esquina, O painel de avisos da esquina exibia os recados da banca..

const PRECO_AVISOS_3885 := 9548
const GORJETA_AVISOS_3885 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_AVISOS_3885)
	comprada = true

static func gorjeta_avisos_3885() -> int:
	return GORJETA_AVISOS_3885 if comprada else 0
