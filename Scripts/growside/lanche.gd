extends RefCounted
class_name LancheDaGalera

## Fatia 133: o lanche da galera comprado na Loja por R$280: com
## lanche e refrigerante na mesa, o mutirao da faxina lava mais fundo
## — remove 45 de Calor em vez de 30. Barriga cheia lava muro feliz.

const PRECO_LANCHE := 280
const CALOR_COM_LANCHE := 45.0
const CALOR_PADRAO := 30.0

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_LANCHE):
		return false
	comprado = true
	return true

static func calor_removido() -> float:
	if comprado:
		return CALOR_COM_LANCHE + CanudoDoSalgado.calor_extra()
	return CALOR_PADRAO
