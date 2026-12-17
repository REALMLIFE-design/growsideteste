extends RefCounted
class_name CofreDoPonto

## O Cofre do Ponto: a poupanca da quebrada. Grana guardada no cofre
## nao tem dono declarado — a policia apreende carteira, cofre fica.
## A contrapartida e vida real: cofre tem teto, e grana parada nao
## fecha negocio nenhum.

const TETO := 2000
const TETO_AMPLIADO := 5000
const PRECO_AMPLIACAO := 400

static var valor := 0
static var ampliado := false

static func teto() -> int:
	# Fatia 111 (Pote do Cofre): o pote de maionese soma +R$1500 no teto.
	# Fatia 180 (Chave do Baú): o baú da laje soma +R$500 no teto.
	return (TETO_AMPLIADO if ampliado else TETO) + PoteDoCofre.extra() + ChaveDoBau.teto_extra()

static func ampliar() -> bool:
	if ampliado or not Grana.gastar(PRECO_AMPLIACAO):
		return false
	ampliado = true
	return true

static func guardar(quanto: int) -> int:
	var espaco := teto() - valor
	var aceito: int = mini(quanto, espaco)
	if aceito <= 0:
		return 0
	if not Grana.gastar(aceito):
		return 0
	valor += aceito
	Grana.adicionar(LuvaDoCofre.troquinho()) # Fatia 279: a luva de feltro rende o troquinho da guardada
	Grana.adicionar(ForroDoCofre.silencio_moeda()) # Fatia 390: o forro de flanela rende a gorjeta do silêncio
	Grana.adicionar(LampadaDoCofre.gorjeta_contagem()) # Fatia 414: a lampadinha rende a gorjeta da contagem na luz
	Grana.adicionar(ElásticoDaNotinha.gorjeta_elastico()) # Fatia 434: o elástico de bolha rende a gorjeta da notinha arrumada
	Grana.adicionar(TampaDoCofre.gorjeta_tampa()) # Fatia 466: a tampa do cofre rende a gorjeta da fechada no trilho
	Grana.adicionar(PanoDoCofre.gorjeta_pano()) # Fatia 493: o pano de pó rende a gorjeta do cofre brilhando
	return aceito

static func sacar(quanto: int) -> int:
	var saida: int = mini(quanto, valor)
	if saida <= 0:
		return 0
	valor -= saida
	Grana.adicionar(saida)
	Grana.adicionar(FundoDoCofre.devolucao(saida)) # Fatia 268: o fundo de garantia devolve 2% do saque
	Grana.adicionar(CuiaDoSaque.troco()) # Fatia 287: a cuia de tererê rende o troco do saque
	Grana.adicionar(PanoDoSaque.deslize_doce()) # Fatia 391: o pano de prato rende a gorjeta do deslize doce
	Grana.adicionar(LataDoTroco.gorjeta_lata()) # Fatia 439: a lata de leite condensado rende a gorjeta do troco certinho
	Grana.adicionar(TigelaDoSaque.gorjeta_tigela()) # Fatia 528: a tigela rende a gorjeta da moeda que não cai no chão
	Grana.adicionar(CarteirinhaDoCofre.gorjeta_carteirinha()) # Fatia 541: a carteirinha rende a gorjeta do sócio sem fila
	return saida
