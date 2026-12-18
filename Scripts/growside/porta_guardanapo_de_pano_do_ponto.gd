class_name PortaGuardanapoDePanoDoPonto
extends RefCounted

## Fatia 1402: o porta-guardanapo de pano de retina no balcão do ponto embrulhava o pão na hora e a visita que levava o pão embrulhado saia com o cheiro de forno no abraço e cada visita rendia prata

const PRECO_GUARDAPANO := 3055
const GORJETA_GUARDAPANO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUARDAPANO)
	comprada = true

static func gorjeta_guardapano() -> int:
	return GORJETA_GUARDAPANO if comprada else 0
