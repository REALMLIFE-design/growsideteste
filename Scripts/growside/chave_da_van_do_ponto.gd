class_name ChaveDaVanDoPonto
extends RefCounted

## Fatia 3012: a chave da van do ponto pendurada no cinto do cobrador abria o dia da linha e a visita que segurou a chave da van ganhou o assento do motorista por cinco minutos e cada visita rendia prata

const PRECO_CHAVEVAN := 7885
const GORJETA_CHAVEVAN := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHAVEVAN)
	comprada = true

static func gorjeta_chavevan() -> int:
	return GORJETA_CHAVEVAN if comprada else 0
