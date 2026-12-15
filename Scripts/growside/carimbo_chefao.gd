extends RefCounted
class_name CarimboDoChefao

## Fatia 249: o carimbo do Chefão, comprado na Loja por R$250.
## Contrato cumprido com o relógio folgado (mais da metade do prazo
## sobrando) recebe o carimbo na folha: +R$30 de bonificação em cima
## do pagamento do Comendador.

const PRECO_CARIMBO := 250
const BONIFICACAO := 30

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CARIMBO):
		return false
	comprada = true
	return true

static func bonificacao(no_prazo_folgado: bool) -> int:
	if comprada and no_prazo_folgado:
		return BONIFICACAO
	return 0
