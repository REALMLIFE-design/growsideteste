class_name CadernetaDeRecadosDaEsquina
extends RefCounted

## Fatia 3804: Caderneta de Recados da Esquina, A caderneta de recados da esquina guardava as mensagens da banca..

const PRECO_RECADOS := 9467
const GORJETA_RECADOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RECADOS)
	comprada = true

static func gorjeta_recados() -> int:
	return GORJETA_RECADOS if comprada else 0
