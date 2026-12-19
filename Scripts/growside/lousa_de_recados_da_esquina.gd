class_name LousaDeRecadosDaEsquina
extends RefCounted

## Fatia 3814: Lousa de Recados da Esquina, A lousa de recados da esquina exibia as mensagens da banca com giz..

const PRECO_RECADOS := 9477
const GORJETA_RECADOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RECADOS)
	comprada = true

static func gorjeta_recados() -> int:
	return GORJETA_RECADOS if comprada else 0
