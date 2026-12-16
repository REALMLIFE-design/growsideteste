extends RefCounted
class_name MercadoDaBrisa

## O Mercado da Brisa: o mercado do set entrega na hora, pelo celular.
## Tres itens de uso real num jogo onde se apanha:
## - KIT MEDICO: costura o que a rua rasgou (+50 de vida).
## - COLETE DO SET: dois minutos de couraca (dano recebido cai a metade).
## - BRISA DA CASA: fuma um e o Calor da rua desce 10 pontos na hora.
## Buff de colete e efemero de proposito: nao entra no save.

const PRECO_KIT_MEDICO := 120
const CURA_KIT_MEDICO := 50.0
const PRECO_COLETE := 350
const DURACAO_COLETE_MS := 120000
const PRECO_BRISA_DA_CASA := 60
const CALOR_BRISA_DA_CASA := 10.0
const PRECO_SEMENTE := 25

static var colete_ate_ms := 0

static func colete_ativo() -> bool:
	return Time.get_ticks_msec() < colete_ate_ms

static func dano_recebido(amount: float) -> float:
	if colete_ativo():
		return amount * 0.5
	return amount

static func usar_kit_medico() -> bool:
	var player := _player()
	if player == null or not Grana.gastar(PRECO_KIT_MEDICO):
		return false
	player.health = minf(player.health + CURA_KIT_MEDICO + SucoDaVo.cura_extra(), player.max_health)
	return true

static func usar_colete() -> bool:
	if not Grana.gastar(PRECO_COLETE):
		return false
	colete_ate_ms = Time.get_ticks_msec() + DURACAO_COLETE_MS
	return true

static func usar_brisa_da_casa() -> bool:
	if not Grana.gastar(PRECO_BRISA_DA_CASA):
		return false
	Calor.nivel = maxf(Calor.nivel - CALOR_BRISA_DA_CASA, 0.0)
	return true

static func comprar_semente() -> bool:
	# Fatia 266 (Atacarejo do Dede): o caixa atrás do balcão fura o preço.
	if not Grana.gastar(AtacarejoDoDede.preco_semente()):
		return false
	Grana.sementes += PacoteDoDede.sementes_por_compra()
	Grana.sementes += CestaDaFeira.brinde() # Fatia 257: a cesta da feira rende o de brinde
	Grana.adicionar(ChapeuDoColono.troquinho()) # Fatia 283: o chapéu de palha devolve o troquinho do caixa
	Grana.adicionar(SacolaDaFeira.descontinho()) # Fatia 311: a sacola de pano rende o descontinho do caixa
	Grana.adicionar(CadernoDoCaixa.troquinho_fiado()) # Fatia 326: o caderno carbonado rende o troquinho do fiado
	Grana.adicionar(EsteiraDoCaixa.troquinho()) # Fatia 339: a esteira do caixa rende o troquinho do bip
	Grana.adicionar(RegistradoraDoCaixa.bip_extra()) # Fatia 359: a registradora canta no bip e rende o troquinho extra
	Grana.adicionar(SementeiraDoBalcao.troquinho_brotacao()) # Fatia 377: a sementeira do balcão rende o troquinho da brotação
	Grana.adicionar(DoceDaBarraca.gratidao_doce()) # Fatia 399: o docinho de amostra rende a gratidão da barraca
	Grana.adicionar(LupinhaDoCaixa.gorjeta_lupinha()) # Fatia 425: a lupinha de vidro rende a gorjeta do troco conferido
	Grana.adicionar(BandejinhaDoCaixa.gorjeta_bandejinha()) # Fatia 442: a bandejinha de plástico rende a gorjeta da moeda certinha
	Grana.adicionar(GavetaDoTroco.gorjeta_gaveta()) # Fatia 474: a gaveta do troco rende a gorjeta da pilha certinha
	Grana.adicionar(BalancaDoQuiosque.gorjeta_balanca()) # Fatia 496: a balança do quiosque rende a gorjeta do peso na medida
	Grana.adicionar(BobinaDoCaixa.gorjeta_bobina()) # Fatia 520: a bobina do caixa rende a gorjeta do cupom redondinho
	Grana.adicionar(CarrinhoDeFeira.gorjeta_feira()) # Fatia 533: o carrinho de feira rende a gorjeta do cliente que encheu tudo
	Grana.adicionar(BalancaDigitalDoMercado.gorjeta_balanca_digital()) # Fatia 546: a balança digital rende a gorjeta de quem confia no número iluminado
	return true

static func _player() -> Node:
	var raiz := Engine.get_main_loop() as SceneTree
	if raiz == null:
		return null
	return raiz.get_first_node_in_group("Player")
