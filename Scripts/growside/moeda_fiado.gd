extends RefCounted
class_name MoedaDoFiado

## Fatia 210: a moeda do fiado, comprada na Loja por R$240: a
## moeda antiga que o Levi pendura na caderneta de capa dura —
## junto com o coração do Corredor, os juros do fiado caem mais
## 0.05. Quem paga em dia merece juro de amigo.

const PRECO_MOEDA := 240
const DESCONTO_MOEDA := 0.05

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_MOEDA):
		return false
	comprada = true
	return true

static func desconto_moeda() -> float:
	if comprada:
		return DESCONTO_MOEDA
	return 0.0
