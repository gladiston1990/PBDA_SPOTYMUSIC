-- 23 QUERIES COM INNER JOIN, LEFT JOIN, RIGHT JOIN

-- 1 - Artistas com seus gêneros

SELECT a.NomeArtista, g.NomeGenero
FROM Artista a
INNER JOIN Genero g 
ON a.fk_genero = g.IdGenero;

-- 2 - Álbuns com seus respectivos artistas

SELECT al.TituloAlbum, ar.NomeArtista
FROM Album al
INNER JOIN Artista ar 
ON al.fk_Artista = ar.IdArtista;

-- 3 - Músicas com título do álbum

SELECT m.NomeMusica, a.TituloAlbum
FROM Musica m
INNER JOIN Album a ON m.fk_Album = a.IdAlbum;

-- 4 - Músicas com seus compositores
SELECT m.NomeMusica, concat( c.NomeCompositor,' ', c.SobreNomeCompositor) as Nome_Completo
FROM Musica m
INNER JOIN Compositores c 
ON m.fk_Compositor = c.IdCompositor;

-- 5 - Músicas em playlist

SELECT m.NomeMusica, p.Playlist
FROM Musica m
INNER JOIN Musica_Playlist mp 
ON m.IdMusica = mp.Fk_Musica
INNER JOIN Playlists p 
ON p.IdPlaylist = mp.Fk_Playlist;

-- 6. Compositores com música

SELECT DISTINCT concat(c.NomeCompositor,' ', SobreNomeCompositor) as 'Nome de Compositores', NomeMusica
FROM Compositores c
INNER JOIN Musica m 
ON c.IdCompositor = m.fk_Compositor;

-- 7 - Playlists com músicas e álbuns

SELECT p.Playlist, m.NomeMusica, a.TituloAlbum
FROM Playlists p
INNER JOIN Musica_Playlist mp 
ON p.IdPlaylist = mp.Fk_Playlist
INNER JOIN Musica m 
ON mp.Fk_Musica = m.IdMusica
INNER JOIN Album a 
ON m.fk_Album = a.IdAlbum;

-- 8 - Todas músicas com artista e gênero

SELECT m.NomeMusica, ar.NomeArtista, g.NomeGenero
FROM Musica m
INNER JOIN Album al 
ON m.fk_Album = al.IdAlbum
INNER JOIN Artista ar 
ON al.fk_Artista = ar.IdArtista
INNER JOIN Genero g 
ON ar.fk_genero = g.IdGenero;

-- 9 - Todas músicas com duração e nome do compositor

SELECT m.NomeMusica, m.Duracao, c.NomeCompositor
FROM Musica m
INNER JOIN Compositores c 
ON m.fk_Compositor = c.IdCompositor;

-- 10 - Listar todas playlists que contenham músicas de um compositor (bruce)

SELECT p.Playlist, m.NomeMusica, c.NomeCompositor
FROM Playlists p
INNER JOIN Musica_Playlist mp 
ON p.IdPlaylist = mp.Fk_Playlist
INNER JOIN Musica m 
ON mp.Fk_Musica = m.IdMusica
INNER JOIN Compositores c 
ON m.fk_Compositor = c.IdCompositor
WHERE c.NomeCompositor = 'Bruce';

-- 11 - Lista de artistas e seus álbuns com ano de lançamento

SELECT ar.NomeArtista, al.TituloAlbum, al.AnoLancamento
FROM Artista ar
INNER JOIN Album al 
ON ar.IdArtista = al.fk_Artista;

-- 12 - Compositores com músicas e álbuns

SELECT c.NomeCompositor, m.NomeMusica, a.TituloAlbum
FROM Compositores c
INNER JOIN Musica m 
ON c.IdCompositor = m.fk_Compositor
INNER JOIN Album a 
ON m.fk_Album = a.IdAlbum;

-- 13 - Artistas e Gêneros associados, musica e tempo de musica

SELECT g.NomeGenero, a.NomeArtista, m.NomeMusica, m.Duracao
FROM Genero g
INNER JOIN Artista a 
ON g.IdGenero = a.fk_genero
INNER JOIN Album al 
ON al.fk_Artista = a.Idartista
INNER JOIN Musica m 
ON m.Fk_Album = Al.IdAlbum;

-- 14 - Todas as músicas com os artistas responsáveis (via álbum)

SELECT m.NomeMusica, ar.NomeArtista
FROM Musica m
INNER JOIN Album al 
ON m.fk_Album = al.IdAlbum
INNER JOIN Artista ar 
ON al.fk_Artista = ar.IdArtista;

-- 15 - Músicas e suas respectivas playlists e compositores

SELECT m.NomeMusica, p.Playlist, concat (c.NomeCompositor,' ', c.SobreNomeCompositor) as Nome_Completo
FROM Musica m
INNER JOIN Musica_Playlist mp 
ON m.IdMusica = mp.Fk_Musica
INNER JOIN Playlists p 
ON mp.Fk_Playlist = p.IdPlaylist
INNER JOIN Compositores c 
ON m.fk_Compositor = c.IdCompositor;

-- 5 QUERIES COM LEFT JOIN

-- 16 - Todos os artistas e seus gêneros

SELECT a.NomeArtista, g.NomeGenero
FROM Artista a
LEFT JOIN Genero g 
ON a.fk_genero = g.IdGenero;

-- 17 - Todos os álbuns com artistas, nome das músicas e tempo de Duração.

SELECT a.TituloAlbum, ar.NomeArtista, m.NomeMusica, m.Duracao
FROM Album a
LEFT JOIN Artista ar 
ON a.fk_Artista = ar.IdArtista
LEFT JOIN Musica m 
ON m.fk_Album = a.IdAlbum;

-- 18 - O Primeiro nome dos compositores com ou sem músicas

SELECT c.NomeCompositor, m.NomeMusica
FROM Compositores c
LEFT JOIN Musica m 
ON c.IdCompositor = m.fk_Compositor;

-- 19 - Todas as playlists com ou sem músicas

SELECT p.Playlist, m.NomeMusica
FROM Playlists p
LEFT JOIN Musica_Playlist mp 
ON p.IdPlaylist = mp.Fk_Playlist
LEFT JOIN Musica m 
ON mp.Fk_Musica = m.IdMusica;

-- 20 - Todos os artistas e álbuns

SELECT ar.NomeArtista, al.TituloAlbum
FROM Artista ar
LEFT JOIN Album al 
ON ar.IdArtista = al.fk_Artista;

-- 5 QUERIES COM RIGHT JOIN

-- 21 - Todos os gêneros e artistas que pertencem 

SELECT g.NomeGenero, a.NomeArtista
FROM Artista a
RIGHT JOIN Genero g 
ON a.fk_genero = g.IdGenero;

-- 22 - Todas as músicas 

SELECT p.Playlist, m.NomeMusica
FROM Musica_Playlist mp
RIGHT JOIN Musica m 
ON mp.Fk_Musica = m.IdMusica
RIGHT JOIN Playlists p 
ON p.IdPlaylist = mp.Fk_Playlist;

-- 23 - Todas as músicas e seus compositores 

SELECT m.NomeMusica, c.NomeCompositor
FROM Musica m
RIGHT JOIN Compositores c 
ON m.fk_Compositor = c.IdCompositor;

-- 24 - Select completo de todos os dados

SELECT
  m.IdMusica,
  m.NomeMusica,
  m.Duracao,
  al.TituloAlbum,
  al.AnoLancamento,
  ar.NomeArtista,
  g.NomeGenero,
  CONCAT(c.NomeCompositor, ' ', c.SobreNomeCompositor) AS Nome_Compositor_Completo
FROM Musica m
INNER JOIN Album al 
ON m.fk_Album = al.IdAlbum
INNER JOIN Artista ar 
ON al.fk_Artista = ar.idArtista
INNER JOIN Genero g 
ON ar.fk_genero = g.IdGenero
INNER JOIN Compositores c 
ON m.fk_Compositor = c.IdCompositor;

-- 25 - Projetar dados da entidade Genero

select * from Genero;

-- 26 - Projetar dados da entidade Artista

select * from artista;

-- 27 - Projetar dados da entidade Album

select * from Album;

-- 28 - Projetar dados da entidade Musica

select * from Musica;

-- 29 - Projetar dados da entidade Compositores

select * from Compositores;

-- 30 - Projetar dados da entidade Playlists

select * from playlists;