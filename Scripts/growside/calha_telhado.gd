extends RefCounted
class_name CalhaDoTelhado

## Calha do telhado: R$260 na Loja do celular. Recolhe a agua da
## chuva do telhado do trailer. Quando o evento CHUVA cai, o Calor
## esfria ainda mais rapido por cima da vela e do dobro natural.

const PRECO_CALHA := 260
const EXTRA_CHUVA := 0.5

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CALHA):
		return false
	comprada = true
	return true

static func fator_extra() -> float:
	if comprada and Eventos.ativo("chuva"):
		return 1.0 + EXTRA_CHUVA
	return 1.0
