class_name JornaleiroDaEsquina
extends RefCounted

## Fatia 3644: Jornaleiro da Esquina, O jornaleiro da esquina anunciava as manchetes do dia para a visita..

const PRECO_JORNAL := 9307
const GORJETA_JORNAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JORNAL)
	comprada = true

static func gorjeta_jornal() -> int:
	return GORJETA_JORNAL if comprada else 0
