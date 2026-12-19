class_name PortaJornalDaEsquina
extends RefCounted

## Fatia 3654: Porta Jornal da Esquina, O porta jornal da esquina deixava o diario do dia visivel para a visita..

const PRECO_JORNAL := 9317
const GORJETA_JORNAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JORNAL)
	comprada = true

static func gorjeta_jornal() -> int:
	return GORJETA_JORNAL if comprada else 0
