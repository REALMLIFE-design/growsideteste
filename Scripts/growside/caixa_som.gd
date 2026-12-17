extends RefCounted
class_name CaixaDeSomDoSetDoBaile

## Fatia 148: a caixa de som do set, comprada na Loja por R$260: duas
## torres de som emprestadas do primo do DJ. Com o grave batendo certo,
## ninguem vai embora — o baile dura 135s em vez de 90s e a danca
## premium rende por mais tempo. O ciclo continua o mesmo: entre um
## baile e outro, o set respira igual.

const PRECO_CAIXA := 260
const DURACAO_COM_CAIXA := 135.0

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CAIXA):
		return false
	comprada = true
	return true

static func duracao_baile() -> float:
	if comprada:
		return DURACAO_COM_CAIXA
	return BaileDoSet.DURACAO_BAILE
