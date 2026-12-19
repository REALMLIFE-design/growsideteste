class_name TermometroDeConservacaoDoAdega
extends RefCounted

## Fatia 3856: Termometro de Conservacao da Adega, O termometro de conservacao da adega monitorava a temperatura dos items..

const PRECO_CONSERVACAO := 9519
const GORJETA_CONSERVACAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CONSERVACAO)
	comprada = true

static func gorjeta_conservacao() -> int:
	return GORJETA_CONSERVACAO if comprada else 0
