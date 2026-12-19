class_name BlocoDeRecadosDaEsquina
extends RefCounted

## Fatia 3744: Bloco de Recados da Esquina, O bloco de recados da esquina guardava as mensagens da banca..

const PRECO_RECADOS := 9407
const GORJETA_RECADOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RECADOS)
	comprada = true

static func gorjeta_recados() -> int:
	return GORJETA_RECADOS if comprada else 0
