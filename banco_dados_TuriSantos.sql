create database if not exists db_turisantos;
 
use db_turisantos;
 
create table tb_usuario(
cd_usuario int primary key not null auto_increment,
nm_usuario varchar (80) not null,
ds_emailUsuario varchar(200) not null unique,
qt_pontosUsuario int default 0,
ds_senhaUsuario varchar(80) not null,
ds_caminhoFotoUsuario varchar(200),
ds_caminhoFotoBanner varchar(200),
ic_conta_admin tinyint(1)
);	

create table tb_turipontos(
cd_titulo int primary key auto_increment,
nm_titulo varchar (80) not null,
qt_pontosNecessario int not null
);

insert into tb_turipontos( nm_titulo, qt_pontosNecessario)
values ('Turista Novato', 100),
('Turista Curioso', 600),
('Turista Experiente', 1200),
('Turista Diferenciado', 1800),
('Turista Esplendido', 2400),
('Desbravador da Baixada', 3000),
('Naturalizado da Baixada', 3600),
('Influenciador da Baixada', 4200),
('Mestre da Baixada', 5400),
('Rei da Baixada', 8000);

create table tb_tipoPontoTuristico(
cd_tipoPontoTuristico int primary key not null auto_increment,
nm_tipoPontoTuristico varchar(80) not null
);
 
create table tb_cidade(
cd_cidade int primary key not null auto_increment,
nm_cidade varchar(80) not null
);

create table tb_eventos(
cd_evento int primary key not null auto_increment,
nm_evento varchar(500) not null,
ds_evento varchar(500) not null,
dt_data_evento datetime,
ds_caminho_foto_evento varchar(500) not null,
ds_tipo_evento varchar(500) not null
);

create table tb_pontosTuristicos(
cd_pontoTuristico int primary key not null auto_increment,
nm_pontoTuristico varchar(80) not null,
ds_pontoTuristico varchar(5000) not null,
ds_precoPontoTuristico varchar(200) not null,
ds_abertura_fechamentoPontoTuristico varchar(200) not null,
qt_somaTotalDeAvaliacao int default 0, 
qt_num_aval int default 0,
ds_caminhoFotoPonto varchar(200) not null
);

create table tb_pontos_fav(
	cd_usuario int not null,
    cd_pontoTuristico int not null,
    constraint foreign key fk_favUsuario (cd_usuario) references tb_usuario (cd_usuario),
    constraint foreign key fk_favPonto (cd_pontoTuristico) references tb_pontosTuristicos (cd_pontoTuristico)
);
 
create table tb_comentarios(
cd_comentario int primary key not null auto_increment,
ds_comentario varchar(500) not null,
cd_usuario int not null,
cd_pontoTuristico int not null,
ds_notaAvaliacaoUsuario varchar(500),
qt_likes int default 0,
qt_dislikes int default 0,
ic_curtido tinyint default 0,
ic_discurtido tinyint default 0,
cd_usu_que_curtiu int,
constraint foreign key fk_comentarioPonto (cd_pontoTuristico) references tb_pontosTuristicos (cd_pontoTuristico),
constraint foreign key fk_comentarioUsuario (cd_usuario) references tb_usuario (cd_usuario)
);

insert into tb_tipoPontoTuristico (nm_tipoPontoTuristico)
values ('Praias'),('Parques'),('Arte'),('Cultura'),('Gastronomia'),('hoteis'),('Monumentos'),('Passeios'),('Esportes'),('comércio');
 
insert into tb_cidade (nm_cidade)
values ('Santos'), ('Guarujá'), ('Praia Grande'), ('São Vicente'), ('Bertioga'), ('Cubatão'), ('Itanhaém'), ('Monguagá'), ('Peruíbe');
 
 
insert into tb_pontosTuristicos (nm_pontoTuristico, qt_somaTotalDeAvaliacao, qt_num_aval,ds_pontoTuristico,ds_caminhoFotoPonto,ds_abertura_fechamentoPontoTuristico,ds_precoPontoTuristico)
values ('Praia do Embaré',0,0,'A Praia do Embaré é um refúgio de areias douradas e águas calmas, proporcionando um cenário idílico para banhistas e amantes da natureza. Com sua ampla extensão, é perfeita para caminhadas revigorantes à beira-mar ou simplesmente relaxar ao sol. A infraestrutura próxima oferece opções de entretenimento e alimentação, tornando-a um destino completo para desfrutar com amigos e família.', 'imagens/pontos_turi/embaré.jpg','Aberto 24 horas','Entrada gratuita'),
('Aquário de santos',0,0,'O Aquário de Santos é um mergulho encantador no mundo submarino, apresentando uma vasta gama de espécies marinhas em seus tanques e exposições. Desde coloridos peixes tropicais até tubarões imponentes, os visitantes podem explorar a rica biodiversidade do oceano de perto. Com programas educativos e interativos, é uma experiência cativante para todas as idades, proporcionando conhecimento e admiração pela vida marinha.','imagens/pontos_turi/aquario.jpeg','Aberto das 9h às 17:30h','Adultos R$ 10,00; Crianças (de 2 a 12 anos) e idosos R$ 5,00'),
('Pinacoteca Benedito Calixto',0,0,'A Pinacoteca Benedito Calixto é um tesouro artístico que abriga uma coleção diversificada de obras de arte, incluindo pinturas, esculturas e artefatos históricos. Situada em um edifício histórico, oferece aos visitantes uma imersão na cultura e na criatividade artística. Com exposições rotativas e eventos culturais, é um destino imperdível para os amantes da arte e da história.','imagens/pontos_turi/pinacoteca.jfif','Aberto das 10h às 18h, exceto às segundas-feiras','Entrada gratuita'),
('Orquidario Municipal de Santos',0,0,'O Orquidário Municipal de Santos é um paraíso botânico que encanta com sua coleção deslumbrante de orquídeas e outras plantas exóticas. Com belos jardins e estufas cuidadosamente mantidas, oferece uma experiência tranquila e serena para os amantes da natureza. Além das flores, o Orquidário também abriga uma variedade de animais, proporcionando um ambiente educativo e relaxante para toda a família.','imagens/pontos_turi/orquidario.jfif','Aberto das 9h às 18h','Entrada gratuita'),
('Memorial das conquistas',0,0,'O Memorial das Conquistas é um tributo à rica história esportiva de Santos, especialmente ao lendário time de futebol Santos FC. Com exposições dedicadas aos grandes momentos e ídolos do clube, oferece aos visitantes uma imersão no legado esportivo da cidade. Com uma atmosfera emocionante e interativa, é um destino obrigatório para os fãs de futebol e entusiastas do esporte.','imagens/pontos_turi/memorial.jpg','Aberto das 9h às 18h','Adultos R$ 10,00; Estudantes e idosos R$ 5,00'),
('VilaBelmiro',0,0,'A Vila Belmiro é um templo sagrado para os aficionados pelo futebol, sendo o estádio histórico que abriga os jogos do Santos FC. Com uma atmosfera vibrante e apaixonada em dias de partida, é um local onde a história do clube ganha vida. Além dos jogos, oferece tours guiados que permitem aos visitantes explorar os bastidores e os segredos deste emblemático estádio.','imagens/pontos_turi/belmiro.jpeg','Aberto em dias de jogo','Preço de entrada varia de acordo com a partida'),
('Emissário Submarino de Santos',0,0,'O Emissário Submarino de Santos é uma obra de engenharia impressionante que se estende pelo mar, proporcionando uma vista panorâmica única da costa. Além de sua função original como emissário de esgoto, tornou-se um ponto de encontro popular para pescadores, praticantes de esportes aquáticos e amantes da natureza. Com seu calçadão e mirante, oferece uma experiência relaxante e contemplativa à beira-mar.','imagens/pontos_turi/emissario.jpg','Aberto das 9h às 17h','Entrada gratuita'),
('Bonde de Santos',0,0,'Além de ser um meio de transporte peculiar, o Bonde de Santos é também uma atração turística por si só. Ao passear pelas ruas históricas da cidade a bordo deste icônico veículo, os visitantes têm a oportunidade de conhecer de perto a arquitetura colonial, os monumentos e os principais pontos de interesse de Santos, enquanto desfrutam de uma experiência única e nostálgica.','imagens/pontos_turi/bonde.jfif','Horários variáveis, consulte o site oficial para mais detalhes','Preço de entrada: R$ 10,00'),
('Casa da Frontaria Azulejada',0,0,'Localizada no coração do centro histórico de Santos, esta casa é um verdadeiro exemplo da influência portuguesa na arquitetura da região. Seus azulejos pintados à mão contam histórias de tempos passados, enquanto seu interior preserva móveis e objetos que remontam ao período colonial, oferecendo aos visitantes uma imersão autêntica no patrimônio cultural da cidade.','imagens/pontos_turi/azulejada.jfif','Aberto das 10h às 18h','Entrada gratuita'),
('Conjunto do Carmo',0,0,'Composto pela Igreja do Carmo, o Convento e o Museu de Arte Sacra, o Conjunto do Carmo é um importante marco histórico e religioso de Santos. A igreja, construída no século XVI, é um exemplo notável da arquitetura barroca, enquanto o convento abriga valiosas obras de arte sacra e relíquias religiosas. O museu complementa a visita, oferecendo aos visitantes uma coleção impressionante de arte sacra brasileira.','imagens/pontos_turi/conjunto.jfif','Aberto das 9h às 18h','Entrada gratuita'),
('Casa do Trem Bélico',0,0,'Este museu histórico revela um lado menos conhecido da história de Santos: sua participação em conflitos bélicos do passado. Localizada em um antigo posto de observação, a Casa do Trem Bélico exibe uma coleção de armas, uniformes e documentos que contam a história da defesa da cidade durante períodos de guerra, proporcionando aos visitantes uma perspectiva única sobre a importância estratégica de Santos ao longo dos séculos.','imagens/pontos_turi/belico.jpg','Aberto das 9h às 17h','Entrada gratuita'),
('Bar do Toninho',0,0,'Este tradicional bar santista é muito mais do que apenas um local para tomar uma cerveja gelada. É um ponto de encontro animado, onde moradores e turistas se reúnem para desfrutar de boa música, petiscos deliciosos e conversas animadas. A atmosfera descontraída e acolhedora do Bar do Toninho faz com que os visitantes se sintam em casa, enquanto saboreiam os sabores autênticos da culinária local.','imagens/pontos_turi/toninho.jfif','Aberto das 17h às 23h','Consumação no local'),
('Churrascaria Tertúlia',0,0,'Uma verdadeira instituição gastronômica em Santos, a Churrascaria Tertúlia é o destino ideal para os amantes de carne. Com um cardápio variado que inclui cortes nobres de carne bovina, suína, aves e cordeiro, esta churrascaria oferece uma experiência gastronômica incomparável, onde a qualidade dos ingredientes e o talento dos churrasqueiros se combinam para criar pratos deliciosos que conquistam até os paladares mais exigentes.','imagens/pontos_turi/tertulia.jpg','Horários de funcionamento variáveis, consulte o site oficial para mais detalhes','Preço médio por pessoa: R$ 70,00'),
('Café Carioca',0,0,'Este charmoso café é um verdadeiro ponto de encontro para os amantes de café em Santos. Com uma atmosfera acolhedora e aconchegante, o Café Carioca oferece uma variedade de cafés especiais, preparados com grãos selecionados e técnicas artesanais, garantindo uma experiência sensorial única para os clientes. Além do café, o cardápio também inclui uma seleção de doces e salgados deliciosos, perfeitos para acompanhar uma xícara quente.','imagens/pontos_turi/carioca.jfif','Aberto das 8h às 21h','Preço médio por pessoa: R$ 20,00'),
('Mar Del Plata',0,0,'Localizado à beira-mar, o Mar del Plata é um destino popular para quem busca relaxar e aproveitar o clima tropical de Santos. Com sua ampla faixa de areia dourada e águas calmas, esta praia é ideal para banhos de sol, caminhadas à beira-mar e atividades aquáticas como natação e stand-up paddle. Além disso, o calçadão que margeia a praia é repleto de quiosques, bares e restaurantes, onde os visitantes podem saborear petiscos típicos da região enquanto apreciam a vista deslumbrante do oceano.','imagens/pontos_turi/plata.jpg','horário de funcionamento variável de acordo com a praia','Consumação no local'),
('Ao Chopp do Gonzaga',0,0,'Este tradicional bar santista é famoso por sua seleção de chopes gelados e petiscos saborosos. Localizado no coração do bairro do Gonzaga, o Ao Chopp do Gonzaga é um ponto de encontro animado, onde moradores e turistas se reúnem para descontrair e aproveitar a vida noturna da cidade. Com música ao vivo, ambiente descontraído e atendimento amigável, este bar é uma escolha certeira para quem busca diversão e boa comida em Santos.','imagens/pontos_turi/chopp.jpg','Aberto das 17h às 2h','Consumação no local'),
('Madê Cozinha Autoral',0,0,'Restaurante animado e moderno com churrasco, Este restaurante é conhecido por sua culinária criativa e autoral, que combina técnicas tradicionais com ingredientes frescos e sazonais. Com um cardápio que muda regularmente para refletir a temporada e a disponibilidade dos ingredientes, o Madê Cozinha Autoral oferece aos clientes uma experiência gastronômica única a cada visita. O ambiente elegante e acolhedor do restaurante é o cenário perfeito para uma refeição memorável em Santos.','imagens/pontos_turi/made.jpg','Aberto das 18h às 23h','Preço médio por pessoa: R$ 80,00'),
('Porta do Sol - Restaurante do Paquito',0,0,'Restaurante espanhol especializado em frutos do mar. O queridinho dos famosos que visitam a região tem o costume de nomear seus pratos em homenagem aos clientes que se tornaram amigos, como Bacalhau à Débora e Polvo à Magrini. Além de peixes e frutos do mar o cardápio conta também com carnes e massas.','imagens/pontos_turi/porta_sol.jpg','aberto das 12h às 15h','Consumação no local'),
('Restaurante São Paulo',0,0,'Com mais de duas décadas de tradição, o Restaurante São Paulo é um dos destinos gastronômicos mais queridos de Santos. Especializado em pratos da culinária brasileira e internacional, este restaurante oferece uma variedade de opções que vão desde frutos do mar frescos até suculentas carnes grelhadas. Com um ambiente acolhedor e atendimento impecável, o Restaurante São Paulo é uma escolha popular entre famílias, casais e grupos de amigos que buscam uma refeição deliciosa em um ambiente descontraído.','imagens/pontos_turi/sao_paulo.jpg','Aberto das 11h às 15h e das 18h às 23h','Preço médio por pessoa: R$ 60,00'),
('J. Garcia Frutos Do Mar',0,0,'Localizado próximo ao porto de Santos, o J. Garcia Frutos do Mar é um paraíso para os amantes de frutos do mar frescos e bem preparados. Com um cardápio que destaca os sabores do mar, este restaurante oferece uma variedade de pratos irresistíveis, como moquecas, bobós, camarões à milanesa e muito mais. O ambiente casual e acolhedor do restaurante, aliado ao atendimento atencioso da equipe, faz com que os clientes se sintam em casa enquanto saboreiam os deliciosos pratos preparados com ingredientes de alta qualidade.','imagens/pontos_turi/garcia.jfif','Aberto das 11h30 às 15h e das 18h às 23h','Preço médio por pessoa: R$ 100,00'),
('Restaurante Almeida',0,0,'Este restaurante familiar é conhecido por sua culinária caseira e ambiente acolhedor. Com um cardápio que destaca os sabores da cozinha brasileira, o Restaurante Almeida oferece uma variedade de pratos tradicionais, como feijoada, moqueca, picadinho e muito mais. O ambiente descontraído e o atendimento caloroso fazem com que os clientes se sintam bem-vindos desde o momento em que entram no restaurante, tornando cada refeição uma experiência memorável.','imagens/pontos_turi/almeida.jpg','Aberto das 11h às 15h e das 18h às 23h','Preço médio por pessoa: R$ 50,00'),
('Pizzaria Van Gogh',0,0,'Esta pizzaria é uma homenagem ao famoso pintor holandês e oferece uma variedade de pizzas artesanais preparadas com ingredientes frescos e de alta qualidade. Com uma massa fina e crocante e coberturas generosas, as pizzas da Pizzaria Van Gogh são verdadeiras obras de arte gastronômicas. O ambiente descontraído e aconchegante do restaurante, aliado ao aroma irresistível das pizzas assando no forno, tornam cada visita uma experiência deliciosa e memorável.','imagens/pontos_turi/van_gogh.jfif','Aberto das 18h às 23h','Preço médio por pessoa: R$ 40,00'),
('Tasca do Porto',0,0,'Inspirado nas tabernas portuguesas, a Tasca do Porto é um pedacinho de Portugal em Santos. Com um ambiente rústico e acolhedor, este restaurante oferece uma variedade de pratos típicos da culinária lusitana, como bacalhau, polvo, caldo verde e pastéis de nata. Além da comida deliciosa, a Tasca do Porto também conta com uma seleção de vinhos portugueses e música ao vivo, garantindo uma experiência autêntica e memorável para os clientes.','imagens/pontos_turi/tasca.jfif','Aberto das 12h às 15h e das 18h às 23h','Preço médio por pessoa: R$ 70,00'),
('Enoteca Decanter Santos',0,0,'Para os apreciadores de vinho, a Enoteca Decanter Santos é um verdadeiro paraíso. Com uma seleção cuidadosamente curada de vinhos nacionais e internacionais, esta loja oferece uma variedade de rótulos para todos os gostos e ocasiões. Além de comprar vinhos, os clientes também podem participar de degustações, cursos e eventos especiais organizados pela enoteca, tornando-a um destino obrigatório para os amantes da bebida de Baco.','imagens/pontos_turi/enoteca.jpg','Aberto das 9h às 19h','Entrada gratuita'),
('Capitães Gastronomia',0,0,'Localizado em um charmoso casarão histórico, o Capitães Gastronomia é um restaurante que combina gastronomia de alta qualidade com um ambiente elegante e sofisticado. Com um cardápio que destaca os sabores da cozinha contemporânea, este restaurante oferece uma variedade de pratos criativos e bem elaborados, preparados com ingredientes frescos e sazonais. O ambiente refinado e o atendimento impecável fazem do Capitães Gastronomia uma escolha popular para ocasiões especiais e jantares românticos em Santos','imagens/pontos_turi/capitães.jfif','Aberto das 12h às 15h e das 19h às 23h','Preço médio por pessoa: R$ 90,00');

-- UPDATE tb_usuario
-- SET ic_conta_admin = 1
-- WHERE cd_usuario = 1;               

-- select * from tb_eventos;

-- select * from tb_pontosTuristicos;	

-- select * from tb_tipoPontoTuristico;
 
-- select * from tb_comentarios;	

-- select * from tb_usuario;

-- select * from tb_turipontos;
 
-- select * from tb_pontos_fav;
	
-- drop database db_turisantos;

-- drop table tb_comentarios;

-- drop table tb_usuario;

-- drop table tb_eventos;

-- drop table tb_pontosTuristicos;