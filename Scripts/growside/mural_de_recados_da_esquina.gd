class_name MuralDeRecadosDaEsquina
extends RefCounted

## Fatia 3794: Mural de Recados da Esquina, O mural de recados da esquina exibia as mensagens da banca..

const PRECO_RECADOS := 9457
const GORJETA_RECADOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RECADOS)
	comprada = true

static func gorjeta_recados() -> int:
	return GORJETA_RECADOS if comprada else 0
