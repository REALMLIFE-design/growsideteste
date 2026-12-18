class_name CaixaDeUvaDoAdego
extends RefCounted

## Fatia 2815: a caixa de uva do adego chegava da serra com o sarrafo quente do caminhão e a visita que provava o cacho da caixa levava o doce da uva itália e cada visita rendia prata

const PRECO_CAIXAUVA := 7294
const GORJETA_CAIXAUVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXAUVA)
	comprada = true

static func gorjeta_caixauva() -> int:
	return GORJETA_CAIXAUVA if comprada else 0
