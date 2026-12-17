extends RefCounted
class_name FarolDeLed

## Farol de LED da moto: R$320 na Loja do celular. Com o farol
## branco cortando a madrugada, o Nino corre frete de noite sem
## medo de buraco — e frete entregue na madrugada paga +R$25
## de gorjeta de quem espera o pacote de madrugada.

const PRECO_FAROL := 320
const BONUS_NOITE := 25

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_FAROL):
		return false
	comprado = true
	return true

static func bonus_noite() -> int:
	if comprado and TurnosDaCidade.noite:
		# Fatia 118 (Bag de Lona): a bag reforçada dobra a gorjeta da madrugada.
		# Fatia 171 (Lente Cristalina): a lente cristalina enxerga o buraco mais longe.
		return int(BONUS_NOITE * BagDeLona.fator_farol()) + LenteCristalina.gorjeta_extra()
	return 0
