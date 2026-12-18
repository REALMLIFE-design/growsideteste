class_name CaixoteDoPessegoDaEsquina
extends RefCounted

## Fatia 3129: o caixote do pessego da esquina chegou com o veludo da casca no amanhecer da feira e a visita que escolheu do caixote do pessego mordeu a fruta sem pressa nenhuma e cada visita rendia prata

const PRECO_CAIXOTEPESSEGO := 8236
const GORJETA_CAIXOTEPESSEGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXOTEPESSEGO)
	comprada = true

static func gorjeta_caixotepessego() -> int:
	return GORJETA_CAIXOTEPESSEGO if comprada else 0
