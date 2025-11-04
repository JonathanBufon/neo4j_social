// === Limpar banco ===
MATCH (n)
DETACH DELETE n;

// === Criação de Usuários ===
CREATE (:Usuario {id: 1, nome: "Ana Silva", data_nasc: date("1995-03-12"), cidade: "Chapecó"});
CREATE (:Usuario {id: 2, nome: "Bruno Costa", data_nasc: date("1992-07-01"), cidade: "Curitiba"});
CREATE (:Usuario {id: 3, nome: "Carla Pereira", data_nasc: date("1998-11-20"), cidade: "Porto Alegre"});
CREATE (:Usuario {id: 4, nome: "Diego Souza", data_nasc: date("1990-05-30"), cidade: "Florianópolis"});
CREATE (:Usuario {id: 5, nome: "Eduarda Lima", data_nasc: date("2000-01-15"), cidade: "Joinville"});
CREATE (:Usuario {id: 6, nome: "Felipe Rocha", data_nasc: date("1993-09-09"), cidade: "Blumenau"});
CREATE (:Usuario {id: 7, nome: "Gabriela Martins", data_nasc: date("1997-12-02"), cidade: "Londrina"});
CREATE (:Usuario {id: 8, nome: "Hugo Fernandes", data_nasc: date("1989-04-18"), cidade: "Manaus"});
CREATE (:Usuario {id: 9, nome: "Isabela Santos", data_nasc: date("1996-06-07"), cidade: "São Paulo"});
CREATE (:Usuario {id: 10, nome: "João Almeida", data_nasc: date("1994-10-25"), cidade: "Rio de Janeiro"});

// === Relacionamentos de amizade e seguidores ===
MATCH
  (u1:Usuario {id:1}),
  (u2:Usuario {id:2}),
  (u3:Usuario {id:3}),
  (u4:Usuario {id:4}),
  (u5:Usuario {id:5}),
  (u6:Usuario {id:6}),
  (u7:Usuario {id:7}),
  (u8:Usuario {id:8}),
  (u9:Usuario {id:9}),
  (u10:Usuario {id:10})
CREATE
  (u1)-[:SIGUE]->(u2),
  (u1)-[:SIGUE]->(u3),
  (u2)-[:SIGUE]->(u3),
  (u2)-[:SIGUE]->(u4),
  (u3)-[:SIGUE]->(u5),
  (u4)-[:SIGUE]->(u1),
  (u5)-[:SIGUE]->(u2),
  (u6)-[:SIGUE]->(u1),
  (u7)-[:SIGUE]->(u3),
  (u8)-[:SIGUE]->(u9),
  (u9)-[:SIGUE]->(u10),
  (u10)-[:SIGUE]->(u1),
  (u6)-[:AMIGO_COM]->(u7),
  (u7)-[:AMIGO_COM]->(u6),
  (u4)-[:AMIGO_COM]->(u5),
  (u5)-[:AMIGO_COM]->(u4);

// === Criação de Postagens ===
CREATE (:Post {id: 1, texto: "Curtindo o fim de semana!", data: date("2025-10-15")});
CREATE (:Post {id: 2, texto: "Boa noite, pessoal :)", data: date("2025-10-20")});
CREATE (:Post {id: 3, texto: "Compartilhando um artigo bacana sobre grafos.", data: date("2025-10-25")});
CREATE (:Post {id: 4, texto: "Foto do meu café hoje", data: date("2025-11-01")});
CREATE (:Post {id: 5, texto: "Anotando ideias para o projeto.", data: date("2025-11-03")});

// === Vincular Posts aos Autores ===
MATCH
  (u1:Usuario {id:1}),
  (u2:Usuario {id:2}),
  (u3:Usuario {id:3}),
  (u5:Usuario {id:5}),
  (u7:Usuario {id:7}),
  (p1:Post {id:1}),
  (p2:Post {id:2}),
  (p3:Post {id:3}),
  (p4:Post {id:4}),
  (p5:Post {id:5})
CREATE
  (u1)-[:POSTOU {data: p1.data}]->(p1),
  (u3)-[:POSTOU {data: p2.data}]->(p2),
  (u2)-[:POSTOU {data: p3.data}]->(p3),
  (u5)-[:POSTOU {data: p4.data}]->(p4),
  (u7)-[:POSTOU {data: p5.data}]->(p5);

// === Curtidas ===
MATCH
  (u1:Usuario {id:1}),
  (u2:Usuario {id:2}),
  (u4:Usuario {id:4}),
  (u6:Usuario {id:6}),
  (u9:Usuario {id:9}),
  (u10:Usuario {id:10}),
  (p1:Post {id:1}),
  (p3:Post {id:3}),
  (p4:Post {id:4}),
  (p5:Post {id:5})
CREATE
  (u2)-[:CURTIU {data: date("2025-11-03")}]->(p1),
  (u4)-[:CURTIU {data: date("2025-11-03")}]->(p1),
  (u6)-[:CURTIU {data: date("2025-11-02")}]->(p3),
  (u1)-[:CURTIU {data: date("2025-11-03")}]->(p4),
  (u9)-[:CURTIU {data: date("2025-11-03")}]->(p5),
  (u10)-[:CURTIU {data: date("2025-11-03")}]->(p3);

// === Comentários ===
CREATE (:Comentario {id: 1, texto: "Boa foto!", data: date("2025-11-01")});
CREATE (:Comentario {id: 2, texto: "Ótimo texto, obrigado por compartilhar.", data: date("2025-10-26")});
CREATE (:Comentario {id: 3, texto: "Concordo totalmente.", data: date("2025-11-03")});
CREATE (:Comentario {id: 4, texto: "Que lugar é esse?", data: date("2025-10-16")});

MATCH
  (u1:Usuario {id:1}),
  (u3:Usuario {id:3}),
  (u5:Usuario {id:5}),
  (u8:Usuario {id:8}),
  (p1:Post {id:1}),
  (p3:Post {id:3}),
  (p4:Post {id:4}),
  (p5:Post {id:5}),
  (c1:Comentario {id:1}),
  (c2:Comentario {id:2}),
  (c3:Comentario {id:3}),
  (c4:Comentario {id:4})
CREATE
  (u8)-[:COMENTOU {data: c1.data}]->(c1),
  (c1)-[:EM]->(p4),
  (u5)-[:COMENTOU {data: c2.data}]->(c2),
  (c2)-[:EM]->(p3),
  (u1)-[:COMENTOU {data: c3.data}]->(c3),
  (c3)-[:EM]->(p5),
  (u3)-[:COMENTOU {data: c4.data}]->(c4),
  (c4)-[:EM]->(p1);

RETURN "IMPORTACAO COMPLETA" AS status;
