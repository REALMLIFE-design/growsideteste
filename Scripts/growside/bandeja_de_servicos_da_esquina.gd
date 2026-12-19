class_name BandejaDeServicosDaEsquina
extends RefCounted

## Fatia 3850: Bandeja de Servicos da Esquina, A bandeja de servicos da esquina reunia os itens da banca..

const PRECO_SERVICOS := 9513
const GORJETA_SERVICOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SERVICOS)
	comprada = true

static func gorjeta_servicos() -> int:
	return GORJETA_SERVICOS if comprada else 0
