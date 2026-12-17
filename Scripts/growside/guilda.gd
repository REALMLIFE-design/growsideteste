extends RefCounted
class_name GuildaDosMotos

## Guilda dos Motos: os motoboys da quadra se organizam e o Nino entra
## na lista. Cupula de R$450 na Loja do celular: com o nome na guilda,
## cada frete entregue no prazo paga 40% a mais — a rede roda pra quem
## roda com a rede. Frete atrasado continua pagando o mesmo: guilda
## ninguem premia entrega fria.

const CUSTO_CUPULA := 450
const FATOR_FRETE := 1.4

static var filiada := false

static func entrar() -> bool:
	if filiada:
		return false
	if not Grana.gastar(CUSTO_CUPULA):
		return false
	filiada = true
	return true

static func frete_no_prazo() -> int:
	# Fatia 135 (Colete da Guilda): com o colete, a cupula da guilda paga melhor.
	if filiada:
		return int(CorridaDaMoto.FRETE * ColeteDaGuilda.fator_frete())
	return CorridaDaMoto.FRETE
