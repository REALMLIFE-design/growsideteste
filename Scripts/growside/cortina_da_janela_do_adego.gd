class_name CortinaDaJanelaDoAdego
extends RefCounted

## Fatia 2985: a cortina da janela do adego de chita florida filtrava o sol da tarde sobre o balcão e a visita que sentou na sombra da cortina da janela descansou a viagem inteira e cada visita rendia prata

const PRECO_CORTINAJANELA := 7804
const GORJETA_CORTINAJANELA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CORTINAJANELA)
	comprada = true

static func gorjeta_cortinajanela() -> int:
	return GORJETA_CORTINAJANELA if comprada else 0
