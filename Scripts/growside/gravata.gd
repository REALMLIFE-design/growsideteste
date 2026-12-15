extends RefCounted
class_name GravataDoFechamento

## Gravata do fechamento: R$280 na Loja do celular. A gravata de festa
## que o Nino guarda pra fechar a venda com cara de gente grande —
## com ela, a gorjeta do som do carro cai em 50% das vendas da esquina,
## em vez de aparecer de vez em quando.

const PRECO_GRAVATA := 280
const CHANCE_SOM := 0.5
const CHANCE_SOM_PADRAO := 0.25

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_GRAVATA):
		return false
	comprado = true
	return true

static func chance_som() -> float:
	if comprado:
		# Fatia 164 (Colar de Botões): com o colar, o fechamento impressiona mais.
		return CHANCE_SOM + ColarDeBotoes.chance_extra()
	return CHANCE_SOM_PADRAO
