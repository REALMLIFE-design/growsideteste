extends RefCounted
class_name BolsinhaDoCartao

## Fatia 333: a bolsinha de lona que o Levi tranca no cinto na hora
## do bico de cartao, comprada no celular por R$240: quando o cartao
## passa sem enrolacao, o dono do cash deixa o agradecimento da
## bolsinha no bolso.

const PRECO_BOLSINHA := 240
const AGRADECIMENTO_POR_APROVADO := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BOLSINHA):
		return false
	comprada = true
	return true

static func agradecimento() -> int:
	if comprada:
		return AGRADECIMENTO_POR_APROVADO
	return 0
