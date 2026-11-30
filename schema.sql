-- 1. USUARIO


CREATE schema brilhae;




CREATE TABLE IF NOT EXISTS usuario (
   id_usuario INTEGER PRIMARY KEY AUTO_INCREMENT,
   nome varchar(255) NOT NULL,
   email varchar(255) NOT NULL UNIQUE,
   telefone varchar(255),
   senha varchar(255) NOT NULL,
   endereco varchar(255),
   foto varchar(255),
   tipo varchar(255) NOT NULL
       CHECK (tipo IN ('cliente', 'prestador', 'admin'))
);


-- 2. CLIENTE
CREATE TABLE IF NOT EXISTS cliente (
   id_cliente INTEGER PRIMARY KEY AUTO_INCREMENT,
   id_usuario INTEGER NOT NULL UNIQUE,
   endereco_entrega varchar(255),
   preferencia_pagamento varchar(255),
   FOREIGN KEY (id_usuario)
       REFERENCES usuario(id_usuario)
       ON DELETE CASCADE
);


-- 3. PRESTADOR
CREATE TABLE IF NOT EXISTS prestador (
   id_prestador INTEGER PRIMARY KEY AUTO_INCREMENT,
   id_usuario INTEGER NOT NULL UNIQUE,
   habilidades varchar(255),
   preco_medio decimal,
   area_atuacao varchar(255),
   cidade varchar(255),
   avaliacao_media decimal DEFAULT 0,
   FOREIGN KEY (id_usuario)
       REFERENCES usuario(id_usuario)
       ON DELETE CASCADE
);


-- 4. SERVICO
CREATE TABLE IF NOT EXISTS servico (
   id_servico INTEGER PRIMARY KEY AUTO_INCREMENT,
   id_prestador INTEGER NOT NULL,
   nome varchar(255) NOT NULL,
   categoria varchar(255),
   descricao varchar(255),
   preco_medio decimal(10,2) NOT NULL,
   area_atuacao varchar(255),
   FOREIGN KEY (id_prestador)
       REFERENCES prestador(id_prestador)
);


-- 5. PEDIDO
CREATE TABLE IF NOT EXISTS pedido (
   id_pedido INTEGER PRIMARY KEY AUTO_INCREMENT,
   id_cliente INTEGER NOT NULL,
   data_solicitacao datetime DEFAULT CURRENT_TIMESTAMP,
   data_agendamento varchar(255),
   horario varchar(255),
   status varchar(255) DEFAULT 'pendente',
   valor_total decimal DEFAULT 0,
   FOREIGN KEY (id_cliente)
       REFERENCES cliente(id_cliente)
);


-- 6. AGENDAMENTO
CREATE TABLE IF NOT EXISTS agendamento (
   id_agendamento INTEGER PRIMARY KEY AUTO_INCREMENT,
   id_pedido INTEGER NOT NULL,
   data date NOT NULL,
   horario varchar(255) NOT NULL,
   status varchar(255) DEFAULT 'pendente',
   observacoes varchar(255),
   FOREIGN KEY (id_pedido)
       REFERENCES pedido(id_pedido)
       ON DELETE CASCADE
);


-- 7. PAGAMENTO
CREATE TABLE IF NOT EXISTS pagamento (
   id_pagamento INTEGER PRIMARY KEY AUTO_INCREMENT,
   id_pedido INTEGER NOT NULL UNIQUE,
   forma_pagamento varchar(255),
   valor_servico decimal NOT NULL DEFAULT 0,
   valor_produto decimal NOT NULL DEFAULT 0,
   status varchar(255) DEFAULT 'pendente',
   data_pagamento varchar(255),
   FOREIGN KEY (id_pedido)
       REFERENCES pedido(id_pedido)
);


-- 8. CATEGORIA_PRODUTO
CREATE TABLE IF NOT EXISTS categoria_produto (
   id_categoria_produto INTEGER PRIMARY KEY AUTO_INCREMENT,
   nome varchar(255) NOT NULL,
   descricao varchar(255)
);


-- 9. PRODUTO
CREATE TABLE IF NOT EXISTS produto (
   id_produto INTEGER PRIMARY KEY AUTO_INCREMENT,
   id_categoria INTEGER NOT NULL,
   nome varchar(255) NOT NULL,
   descricao varchar(255),
   preco decimal NOT NULL,
   estoque INTEGER NOT NULL DEFAULT 0,
   foto varchar(255),
   FOREIGN KEY (id_categoria)
       REFERENCES categoria_produto(id_categoria_produto)
);


-- 10. AVALIACAO
CREATE TABLE IF NOT EXISTS avaliacao (
   id_avaliacao INTEGER PRIMARY KEY AUTO_INCREMENT,
   id_pedido INTEGER NOT NULL,
   id_prestador INTEGER NOT NULL,
   nota decimal(10,2)  NOT NULL CHECK (nota >= 0 AND nota <= 5),
   comentario varchar(255),
   data date DEFAULT (CURRENT_DATE),
   FOREIGN KEY (id_pedido)
       REFERENCES pedido(id_pedido),
   FOREIGN KEY (id_prestador)
       REFERENCES prestador(id_prestador)
);


-- 11. USUARIO_ADMIN
CREATE TABLE IF NOT EXISTS usuario_admin (
   id_admin INTEGER PRIMARY KEY AUTO_INCREMENT,
   id_usuario INTEGER NOT NULL UNIQUE,
   cargo varchar(255),
   FOREIGN KEY (id_usuario)
       REFERENCES usuario(id_usuario)
       ON DELETE CASCADE
);


-- 12. CHAT
CREATE TABLE IF NOT EXISTS chat (
   id_chat INTEGER PRIMARY KEY AUTO_INCREMENT,
   id_pedido INTEGER NOT NULL,
   mensagem varchar(255) NOT NULL,
   data datetime DEFAULT CURRENT_TIMESTAMP,
   remetente varchar(255) NOT NULL,
   FOREIGN KEY (id_pedido)
       REFERENCES pedido(id_pedido)
       ON DELETE CASCADE
);


-- 13. RELACIONAMENTO PEDIDO N:N SERVICO
-- 1. USUARIO


CREATE TABLE IF NOT EXISTS usuario (


   id_usuario INTEGER PRIMARY KEY AUTO_INCREMENT,


   nome varchar(255) NOT NULL,


   email varchar(255) NOT NULL UNIQUE,


   telefone varchar(255),


   senha varchar(255) NOT NULL,


   endereco varchar(255),


   foto varchar(255),


   tipo varchar(255) NOT NULL


       CHECK (tipo IN ('cliente', 'prestador', 'admin'))


);




-- 2. CLIENTE


CREATE TABLE IF NOT EXISTS cliente (


   id_cliente INTEGER PRIMARY KEY AUTO_INCREMENT,


   id_usuario INTEGER NOT NULL UNIQUE,


   endereco_entrega varchar(255),


   preferencia_pagamento varchar(255),


   FOREIGN KEY (id_usuario)


       REFERENCES usuario(id_usuario)


       ON DELETE CASCADE


);




-- 3. PRESTADOR


CREATE TABLE IF NOT EXISTS prestador (


   id_prestador INTEGER PRIMARY KEY AUTO_INCREMENT,


   id_usuario INTEGER NOT NULL UNIQUE,


   habilidades varchar(255),


   preco_medio decimal,


   area_atuacao varchar(255),


   cidade varchar(255),


   avaliacao_media decimal DEFAULT 0,


   FOREIGN KEY (id_usuario)


       REFERENCES usuario(id_usuario)


       ON DELETE CASCADE


);




-- 4. SERVICO


CREATE TABLE IF NOT EXISTS servico (


   id_servico INTEGER PRIMARY KEY AUTO_INCREMENT,


   id_prestador INTEGER NOT NULL,


   nome varchar(255) NOT NULL,


   categoria varchar(255),


   descricao varchar(255),


   preco_medio decimal(10,2) NOT NULL,


   area_atuacao varchar(255),


   FOREIGN KEY (id_prestador)


       REFERENCES prestador(id_prestador)


);




-- 5. PEDIDO


CREATE TABLE IF NOT EXISTS pedido (


   id_pedido INTEGER PRIMARY KEY AUTO_INCREMENT,


   id_cliente INTEGER NOT NULL,


   data_solicitacao datetime DEFAULT CURRENT_TIMESTAMP,


   data_agendamento varchar(255),


   horario varchar(255),


   status varchar(255) DEFAULT 'pendente',


   valor_total decimal DEFAULT 0,


   FOREIGN KEY (id_cliente)


       REFERENCES cliente(id_cliente)


);




-- 6. AGENDAMENTO


CREATE TABLE IF NOT EXISTS agendamento (


   id_agendamento INTEGER PRIMARY KEY AUTO_INCREMENT,


   id_pedido INTEGER NOT NULL,


   data date NOT NULL,


   horario varchar(255) NOT NULL,


   status varchar(255) DEFAULT 'pendente',


   observacoes varchar(255),


   FOREIGN KEY (id_pedido)


       REFERENCES pedido(id_pedido)


       ON DELETE CASCADE


);




-- 7. PAGAMENTO


CREATE TABLE IF NOT EXISTS pagamento (


   id_pagamento INTEGER PRIMARY KEY AUTO_INCREMENT,


   id_pedido INTEGER NOT NULL UNIQUE,


   forma_pagamento varchar(255),


   valor_servico decimal NOT NULL DEFAULT 0,


   valor_produto decimal NOT NULL DEFAULT 0,


   status varchar(255) DEFAULT 'pendente',


   data_pagamento varchar(255),


   FOREIGN KEY (id_pedido)


       REFERENCES pedido(id_pedido)


);




-- 8. CATEGORIA_PRODUTO


CREATE TABLE IF NOT EXISTS categoria_produto (


   id_categoria_produto INTEGER PRIMARY KEY AUTO_INCREMENT,


   nome varchar(255) NOT NULL,


   descricao varchar(255)


);




-- 9. PRODUTO


CREATE TABLE IF NOT EXISTS produto (


   id_produto INTEGER PRIMARY KEY AUTO_INCREMENT,


   id_categoria INTEGER NOT NULL,


   nome varchar(255) NOT NULL,


   descricao varchar(255),


   preco decimal NOT NULL,


   estoque INTEGER NOT NULL DEFAULT 0,


   foto varchar(255),


   FOREIGN KEY (id_categoria)


       REFERENCES categoria_produto(id_categoria_produto)


);




-- 10. AVALIACAO


CREATE TABLE IF NOT EXISTS avaliacao (


   id_avaliacao INTEGER PRIMARY KEY AUTO_INCREMENT,


   id_pedido INTEGER NOT NULL,


   id_prestador INTEGER NOT NULL,


   nota decimal(10,2)  NOT NULL CHECK (nota >= 0 AND nota <= 5),


   comentario varchar(255),


   data date DEFAULT (CURRENT_DATE),


   FOREIGN KEY (id_pedido)


       REFERENCES pedido(id_pedido),


   FOREIGN KEY (id_prestador)


       REFERENCES prestador(id_prestador)


);




-- 11. USUARIO_ADMIN


CREATE TABLE IF NOT EXISTS usuario_admin (


   id_admin INTEGER PRIMARY KEY AUTO_INCREMENT,


   id_usuario INTEGER NOT NULL UNIQUE,


   cargo varchar(255),


   FOREIGN KEY (id_usuario)


       REFERENCES usuario(id_usuario)


       ON DELETE CASCADE


);




-- 12. CHAT


CREATE TABLE IF NOT EXISTS chat (


   id_chat INTEGER PRIMARY KEY AUTO_INCREMENT,


   id_pedido INTEGER NOT NULL,


   mensagem varchar(255) NOT NULL,


   data datetime DEFAULT CURRENT_TIMESTAMP,


   remetente varchar(255) NOT NULL,


   FOREIGN KEY (id_pedido)


       REFERENCES pedido(id_pedido)


       ON DELETE CASCADE


);




-- 13. RELACIONAMENTO PEDIDO N:N SERVICO


CREATE TABLE IF NOT EXISTS pedido_servico (


   id_pedido INTEGER NOT NULL,


   id_servico INTEGER NOT NULL,


   PRIMARY KEY (id_pedido, id_servico),


   FOREIGN KEY (id_pedido)


       REFERENCES pedido(id_pedido)


       ON DELETE CASCADE,


   FOREIGN KEY (id_servico)


       REFERENCES servico(id_servico)


);




-- 14. RELACIONAMENTO AGENDAMENTO N:N PRODUTO


CREATE TABLE IF NOT EXISTS agendamento_produto (


   id_agendamento INTEGER NOT NULL,


   id_produto INTEGER NOT NULL,


   PRIMARY KEY (id_agendamento, id_produto),


   FOREIGN KEY (id_agendamento)


       REFERENCES agendamento(id_agendamento)


       ON DELETE CASCADE,


   FOREIGN KEY (id_produto)


       REFERENCES produto(id_produto)


);
