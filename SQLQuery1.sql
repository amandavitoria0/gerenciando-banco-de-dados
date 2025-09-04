CREATE DATABASE produtos;
USE produtos;

CREATE TABLE AvaliacoesProdutos (
id INT PRIMARY KEY IDENTITY,
id_usuario INT NOT NULL,
id_produto INT NOT NULL,
nota INT NOT NULL CHECK (nota BETWEEN 1 AND 5),
comentario TEXT,
data_avaliacao DATE
)

CREATE TABLE VariacoesProduto (
id INT PRIMARY KEY IDENTITY,
produto INT,
tamanho VARCHAR(5),
cor VARCHAR(50),
estoque INT DEFAULT 0 CHECK (estoque = 0)
);


INSERT INTO VariacoesProduto (id ,produto, tamanho, cor, estoque)
VALUES 
(1, 'P', 'Azul', 10),
(1, 'M', 'Azul', 15),
(1, 'G', 'Azul', 5);


INSERT INTO AvaliacoesProdutos (id_usuario, id_produto, nota, comentario)
VALUES
(1, 1, 5, 'Excelente qualidade e ótimo caimento!'),
(2, 2, 4, 'Produto bonito, mas o tecido poderia ser melhor.'),
(3, 1, 3, 'Esperava mais pela blusa');


ALTER TABLE produtos DROP COLUMN tamanho;
ALTER TABLE produtos DROP COLUMN cor;
ALTER TABLE produtos DROP COLUMN estoque;

CREATE TABLE usuarios (
nome VARCHAR(100) NOT NULL,
);

UPDATE VariacoesProduto
SET produto = 10
WHERE produto = 'Blusa de Linho' AND tamanho = 'M';

DELETE FROM AvaliacoesProdutos
WHERE id = 2

SELECT 
   p.nome AS produto,
   v.tamanho AS tamanho,
   v.cor AS cor,
   e.quantidade AS estoque
   )

FROM 
    produtos p
JOIN 
    variacoes v ON p.id = v.produto_id
JOIN 
    estoque e ON v.id = e.variacao_id
WHERE 
    p.nome = 'Vestido Midi Floral';

Produtos (
id INT PRIMARY KEY IDENTITY,
nome VARCHAR(255)
)

SELECT
    p.nome AS produto,
    a.nota,
    a.comentario
FROM
    Avaliacoes a
JOIN
    Produtos p ON a.produto_id = p.id
WHERE
    a.usuario_id = 123;

Avaliacoes (
id INT PRIMARY KEY,
usuario_id INT,
produto_id INT,
nota INT,
comentario TEXT,
data_avaliacao DATETIME,
FOREIGN KEY (usuario_id) REFERENCES Usuarios(id),
FOREIGN KEY (produto_id) REFERENCES Produtos(id)



