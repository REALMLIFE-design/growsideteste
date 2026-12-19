class_name CestoDeJornalDaEsquina
extends RefCounted

## Fatia 3599: Cesto de Jornal da Esquina, O cesto de jornal da esquina guardava os exemplares do dia para a visita ler..

const PRECO_JORNAL := 9262
const GORJETA_JORNAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JORNAL)
	comprada = true

static func gorjeta_jornal() -> int:
	return GORJETA_JORNAL if comprada else 0
