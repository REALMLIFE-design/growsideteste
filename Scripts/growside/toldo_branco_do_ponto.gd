class_name ToldoBrancoDoPonto
extends RefCounted

## Fatia 1717: o toldo branco do ponto enxergava de longe na curva da avenida e a visita que achava o toldo branco do ponto nunca mais esquecia o endereço e cada visita rendia prata

const PRECO_toldobranco := 4000
const GORJETA_toldobranco := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_toldobranco)
	comprada = true

static func gorjeta_toldobranco() -> int:
	return GORJETA_toldobranco if comprada else 0
