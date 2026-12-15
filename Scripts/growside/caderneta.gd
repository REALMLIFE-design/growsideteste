extends RefCounted
class_name CadernetaDoFiado

## Caderneta do fiado: R$350 na Loja do celular. Uma caderneta de
## capa dura onde o Nino anota cada pagamento em dia. O Corredor
## olha a caderneta, bate o martelo: quem paga certo merece desconto
## — os juros do emprestimo caem de 25% para 10%.

const PRECO_CADERNETA := 350
const DESCONTO := 0.10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CADERNETA):
		return false
	comprada = true
	return true

static func fator_juros() -> float:
	if comprada:
		# Fatia 178 (Coração do Corredor): com o santo no bolso, os juros amolecem.
		return 1.0 + DESCONTO - CoracaoDoCorredor.desconto_extra() - MoedaDoFiado.desconto_moeda()
	return FiadoDoCorredor.JUROS
