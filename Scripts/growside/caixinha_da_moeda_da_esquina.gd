class_name CaixinhaDaMoedaDaEsquina
extends RefCounted

## Fatia 2954: a caixinha da moeda da esquina de lata de leite guardava o troco do troco do dia e a visita que trocou na caixinha da moeda saiu com a moeda do bom dia e cada visita rendia prata

const PRECO_CAIXINHAMOEDA := 7711
const GORJETA_CAIXINHAMOEDA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXINHAMOEDA)
	comprada = true

static func gorjeta_caixinhamoeda() -> int:
	return GORJETA_CAIXINHAMOEDA if comprada else 0
