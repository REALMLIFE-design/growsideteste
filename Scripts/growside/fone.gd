extends RefCounted
class_name FoneDoPinho

## Fatia 127: o fone emprestado do Pinho, comprado na Loja por R$300,
## faz a Encomenda da Equipe pagar 90% do precinho da rua em vez de 80%.

const PRECO_FONE := 300
const FATOR_COM_FONE := 0.9
const FATOR_PADRAO := 0.8

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_FONE):
		return false
	comprado = true
	return true

static func fator_preco() -> float:
	if comprado:
		return FATOR_COM_FONE
	return FATOR_PADRAO
