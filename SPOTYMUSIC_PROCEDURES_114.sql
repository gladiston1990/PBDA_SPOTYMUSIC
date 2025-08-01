
-- CRIANDO PROCEDURES

-- procedure para inserir valores na tabela GENERO

Delimiter $$
create procedure P_INSERIR_GENERO(n VARCHAR (30))
begin
INSERT INTO GENERO 
VALUES 
(null, N);
end $$
Delimiter ;


-- procedure para inserir valores na tabela ARTISTA

Delimiter $$
create procedure P_INSERIR_ARTISTA(NA varchar (30), FKG INT)
begin
INSERT INTO ARTISTA 
VALUES 
(null, NA, FKG);
end $$
Delimiter ;



-- procedure para inserir valores na tabela ALBUM
Delimiter $$
create procedure P_INSERIR_ALBUM(TA varchar (40), AL year, FKA INT)
begin
INSERT INTO ALBUM 
VALUES 
(null, TA, AL, FKA);
end $$
Delimiter ;



-- procedure para inserir valores na tabela COMPOSITORES

Delimiter $$
create procedure P_INSERIR_COMPOSITORES(NC varchar (40), SN varchar (40))
begin
INSERT INTO COMPOSITORES 
VALUES 
(null, NC, SN);
end $$
Delimiter ;


-- procedure para inserir valores na tabela MUSICA

Delimiter $$
create procedure P_INSERIR_MUSICA(D time, NM varchar (40), FKAL INT, FKCOM INT)
begin
INSERT INTO MUSICA 
VALUES 
(null, D, NM, FKAl, FKCOM);
end $$
Delimiter ;

-- procedure para inserir valores na tabela PLAYLISTS

Delimiter $$
create procedure P_INSERIR_PLAYLISTS(PLAY varchar (50))
begin
INSERT INTO PLAYLISTS 
VALUES 
(null, PLAY);
end $$
Delimiter ;



-- procedure para inserir valores na tabela MUSICA_PLAYLIST

Delimiter $$
create procedure P_INSERIR_MUSICA_PLAYLIST(FKM INT, FKPLAY INT)
begin
INSERT INTO MUSICA_PLAYLIST
VALUES 
(FKM, FKPLAY);
end $$
Delimiter ;

