class_name PainelDeDestaquesDaEsquina
extends RefCounted

## Fatia 3925: Painel de Destaques da Esquina, O painel de destaques da esquina destacava as promocoes da banca..

const PRECO_PAINEL_DESTAQUES := 9588
const GORJETA_PAINEL_DESTAQUES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PAINEL_DESTAQUES)
	comprada = true

static func gorjeta_painel_destaques() -> int:
	return GORJETA_PAINEL_DESTAQUES if comprada else 0
