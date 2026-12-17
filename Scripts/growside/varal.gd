extends RefCounted
class_name ChaveDoVaral

## Chave do varal: R$300 na Loja do celular. A chave grande que a
## dona do varal da laje empresta pro Nino — morador conhecido paga
## menos na porta: a próxima moradia sai 15% mais barata.

const PRECO_CHAVE := 300
const DESCONTO := 0.15

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CHAVE):
		return false
	comprada = true
	return true

static func preco_moradia(preco: int) -> int:
	if comprada:
		return int(preco * (1.0 - DESCONTO))
	return preco
