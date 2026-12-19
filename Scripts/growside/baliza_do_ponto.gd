class_name BalizaDoPonto
extends RefCounted

## Fatia 3659: Baliza do Ponto, A baliza do ponto de venda sinalizava a saida da plataforma com seguranca..

const PRECO_SINALIZACAO := 9322
const GORJETA_SINALIZACAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SINALIZACAO)
	comprada = true

static func gorjeta_sinalizacao() -> int:
	return GORJETA_SINALIZACAO if comprada else 0
