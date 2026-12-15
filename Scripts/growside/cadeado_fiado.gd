extends RefCounted
class_name CadeadoDoFiado

## Fatia 256: o cadeado do fiado, comprado na Loja por R$240.
## Cadeado de grade que o Nino pendura na porta do trailer quando
## pega agiota: quando a cobrança bate, o susto é menor — o Calor
## da cobrança sobe 8.0 em vez de 15.0.

const PRECO_CADEADO := 240
const CALOR_COBRANCA := 8.0

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CADEADO):
		return false
	comprada = true
	return true

static func calor_cobranca() -> float:
	if comprada:
		return CALOR_COBRANCA
	return 15.0
