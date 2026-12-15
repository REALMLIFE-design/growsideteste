extends RefCounted
class_name FardamentoDoTroco

## Fatia 254: o fardamento do troco, comprado na Loja por R$230.
## Uniforme combinado pra equipe do Smoke Way: camiseta do tamanho,
## boné virado e caixinha de troco — quem passa no ponto vê loja
## de verdade e deixa gorjeta: cada venda passiva do ponto paga
## +R$12 de caixinha.

const PRECO_FARDA := 230
const CAIXINHA := 12

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FARDA):
		return false
	comprada = true
	return true

static func caixinha() -> int:
	if comprada:
		return CAIXINHA
	return 0
