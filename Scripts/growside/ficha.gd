extends RefCounted
class_name FichaDoCorredor

## Fatia 145: a ficha do Corredor, comprada na Loja por R$280: a
## plaquinha de vinte que fica pendurada no botequim — nome do Nino
## no mural dos bons pagadores. O limite do emprestimo sobe a cada 3
## vendas na rua em vez de 5.

const PRECO_FICHA := 280
const VENDAS_COM_FICHA := 3
const VENDAS_PADRAO := 5

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FICHA):
		return false
	comprada = true
	return true

static func vendas_por_ampliacao() -> int:
	if comprada:
		return VENDAS_COM_FICHA
	return FiadoDoCorredor.VENDAS_POR_AMPLIACAO
