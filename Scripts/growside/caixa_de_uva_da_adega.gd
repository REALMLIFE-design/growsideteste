class_name CaixaDeUvaDaAdega
extends RefCounted

## Fatia 2105: a caixa de uva da adega chegou da colheita da serra com o palha cheirando a sempre e o fregues que escolheu na caixa de uva da adega e cada visita rendia prata

const PRECO_CAIXAUVA := 5164
const GORJETA_CAIXAUVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXAUVA)
	comprada = true

static func gorjeta_caixauva() -> int:
	return GORJETA_CAIXAUVA if comprada else 0
