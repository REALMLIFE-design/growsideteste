class_name PainelDeRecadosDaEsquina
extends RefCounted

## Fatia 3935: Painel de Recados da Esquina, O painel de recados da esquina exibia as mensagens da banca..

const PRECO_RECADOS_3935 := 9598
const GORJETA_RECADOS_3935 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RECADOS_3935)
	comprada = true

static func gorjeta_recados_3935() -> int:
	return GORJETA_RECADOS_3935 if comprada else 0
