extends RefCounted
class_name NomeNaRua

## Nome na rua: R$700 na Loja do celular. O apelido que o set
## gravou na parede do ponto: quem conhece o Nino ja chega sabendo
## que a brisa e boa — cada ponto de reputacao vale +R$10 no preco
## em vez de +R$5.

const PRECO_NOME := 700
const POR_PONTO := 10

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_NOME):
		return false
	comprado = true
	return true

static func bonus_por_ponto() -> int:
	if comprado:
		return POR_PONTO
	return 5
