class_name MuralDeRecadosDaEsquinaLote3985
extends RefCounted

## Fatia 3985: Mural de Recados da Esquina, O mural de recados da esquina exibia as mensagens da banca..

const PRECO_MURAL_RECADOS := 9648
const GORJETA_MURAL_RECADOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURAL_RECADOS)
	comprada = true

static func gorjeta_mural_recados() -> int:
	return GORJETA_MURAL_RECADOS if comprada else 0
