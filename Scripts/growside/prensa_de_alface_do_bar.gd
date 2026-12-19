class_name PrensaDeAlfaceDoBar
extends RefCounted

## Fatia 1968: a prensa de alface do bar esmagava o folhas do sanduiche da madrugada com o peso do costume e o fregues que mordeu o sanduiche da prensa de alface do bar almoou o lanche inteiro sem resmungo e cada visita rendia prata

const PRECO_PRENSAALFACE := 4753
const GORJETA_PRENSAALFACE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRENSAALFACE)
	comprada = true

static func gorjeta_prensaalface() -> int:
	return GORJETA_PRENSAALFACE if comprada else 0
