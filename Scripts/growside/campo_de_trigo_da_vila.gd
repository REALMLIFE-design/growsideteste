class_name CampoDeTrigoDaVila
extends RefCounted

## Fatia 1229: o campo de trigo atras da vila dourava no fim de tarde
## e a visita parava pra olhar e ficava mais tempo e a prata rendia.
## Padrao visual (qualidade maxima): ceu dourado, sol quente e horizonte
## pintado — o mundo fica americano stylized quando o campo esta comprado.

const PRECO_CAMPO := 2548
const GORJETA_CAMPO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAMPO)
	comprada = true

static func gorjeta_campo() -> int:
	return GORJETA_CAMPO if comprada else 0

static func cor_ceu_topo() -> Color:
	return Color(0.25, 0.47, 0.75) if comprada else Color(0.35, 0.52, 0.78)

static func cor_horizonte() -> Color:
	return Color(0.92, 0.83, 0.66) if comprada else Color(0.75, 0.75, 0.75)

static func cor_sol() -> Color:
	return Color(1.0, 0.88, 0.68) if comprada else Color(1.0, 0.95, 0.9)

static func energia_sol() -> float:
	return 1.3 if comprada else 1.0

static func aplicar_no_ambiente(env: Environment, sol: DirectionalLight3D) -> void:
	var ceu := env.sky.sky_material as ProceduralSkyMaterial
	if ceu != null:
		ceu.sky_top_color = cor_ceu_topo()
		ceu.sky_horizon_color = cor_horizonte()
	sol.light_color = cor_sol()
	sol.light_energy = energia_sol()
