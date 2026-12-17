class_name CartelaDoMotorista
extends RefCounted

## Cartela do Motorista: R$220 na Loja do celular. A cartela de
## freguês furadinho no painel do taxi: a cada 4 corridas, a próxima
## viagem sai de graça (o cartão do motorista cobre a corrida).

const PRECO_CARTELA := 220
const CORRIDAS_FIDELIDADE := 4

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CARTELA):
		return false
	comprada = true
	return true

static func corrida_gratis(corridas: int) -> bool:
	if comprada and corridas > 0 and corridas % CORRIDAS_FIDELIDADE == 0:
		return true
	return false
