extends RefCounted
class_name PalpiteDoCara

## Fatia 169: o palpite do cara, comprado na Loja por R$260: o
## número que o cara da rifa sussurra no ouvido na hora do sorteio —
## com o bilhete premiado na mão, o palpite cai como pedra: a chance
## do sorteio do set sobe de 40% pra 55%.

const PRECO_PALPITE := 260
const CHANCE_BONUS := 0.15

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_PALPITE):
		return false
	comprado = true
	return true

static func chance_bonus() -> float:
	if comprado:
		return CHANCE_BONUS
	return 0.0
