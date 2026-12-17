extends RefCounted
class_name ApitoDoVigia

## Apito do vigia: R$260 na Loja do celular. O apito agudo que o Nino
## pendura na varanda da laje — com sopro alcance de quadra, o vigia
## avisa mais cedo: o Calor que ele corta sobe de 50% pra 65%.

const PRECO_APITO := 260
const FATOR_APITO := 0.35

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_APITO):
		return false
	comprado = true
	return true

static func fator_vigia() -> float:
	if comprado:
		# Fatia 161 (Binóculo do Vigia): com o binóculo, o vigia enxerga mais longe.
		return FATOR_APITO - BinoculoDoVigia.bonus_corte()
	return VigiaDoTelhado.FATOR_VIGIA
