class_name BlocoDePautaDaEsquina
extends RefCounted

## Fatia 3774: Bloco de Pauta da Esquina, O bloco de pauta da esquina anotava a ordem do dia da banca..

const PRECO_PAUTA := 9437
const GORJETA_PAUTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PAUTA)
	comprada = true

static func gorjeta_pauta() -> int:
	return GORJETA_PAUTA if comprada else 0
