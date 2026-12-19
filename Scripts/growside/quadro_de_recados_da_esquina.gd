class_name QuadroDeRecadosDaEsquina
extends RefCounted

## Fatia 3784: Quadro de Recados da Esquina, O quadro de recados da esquina exibia as mensagens da banca..

const PRECO_RECADOS := 9447
const GORJETA_RECADOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RECADOS)
	comprada = true

static func gorjeta_recados() -> int:
	return GORJETA_RECADOS if comprada else 0
