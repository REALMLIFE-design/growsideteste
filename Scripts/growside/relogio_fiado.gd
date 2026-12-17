extends RefCounted
class_name RelogioDoFiado

## Relógio do fiado: R$220 na Loja do celular. O relógio penhorado
## no balcão da esquina: cada vez que a cobrança do agiota passa
## por cima, o penhor cobre +R$15 do estrago.

const PRECO_RELOGIO := 220
const INDENIZACAO_POR_COBRANCA := 15

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_RELOGIO):
		return false
	comprada = true
	return true

static func indenizacao() -> int:
	if comprada:
		return INDENIZACAO_POR_COBRANCA
	return 0
