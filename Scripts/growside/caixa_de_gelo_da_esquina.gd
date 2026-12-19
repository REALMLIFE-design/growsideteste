class_name CaixaDeGeloDaEsquina
extends RefCounted

## Fatia 1519: a caixa de gelo da esquina gelava a cerveja do vendedor ambulante e a visita que comprava uma gelada puxava assunto na sombra da caixa e cada visita rendia prata

const PRECO_caixagelo := 3406
const GORJETA_caixagelo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caixagelo)
	comprada = true

static func gorjeta_caixagelo() -> int:
	return GORJETA_caixagelo if comprada else 0
