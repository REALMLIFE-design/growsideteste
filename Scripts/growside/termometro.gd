extends RefCounted
class_name TermometroDoCorredor

## Termômetro do corredor: R$280 na Loja do celular. O termômetro
## de vidro que o Nino pendura no pescoço — olhando o Calor de perto,
## quando a polícia chega perto de dar o bote ele já sabe esfriar a
## boca: o Calor desce 20% mais rápido depois da metade do limite.

const PRECO_TERMOMETRO := 280
const ACELERACAO := 1.2

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_TERMOMETRO):
		return false
	comprado = true
	return true

static func acelerar_esfriamento(fator: float, nivel: float, limite: float) -> float:
	if comprado and nivel > limite * 0.5:
		return fator * (ACELERACAO + CapaDoTermometro.aceleracao_extra())
	return fator
