extends RefCounted
class_name AdvogadoDoSet

## Advogado do Set: R$900 na Loja do celular. O dr. Bezerra atende
## o set de madrugada, cobrataxa de consulta so uma vez e fica na
## lista de contato. Quando a viatura leva o Levi, o advogado chega
## antes da ficha bater: as "despesas de reserva" caem de R$100
## para R$40.

const PRECO_CONSULTA := 900
const TAXA_DEPOIS := 40

static var contratado := false

static func comprar() -> bool:
	if contratado:
		return false
	if not Grana.gastar(PRECO_CONSULTA):
		return false
	contratado = true
	return true

static func taxa() -> int:
	if contratado:
		return TAXA_DEPOIS
	return Prisao.TAXA_RESERVA
