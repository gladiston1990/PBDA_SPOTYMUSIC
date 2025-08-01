
-- PROCEDURE PARA INSERIR 1 ID NA ENTIDADE GENERO
CALL P_INSERIR_GENERO('ROCK');
SELECT * FROM GENERO;
-- INSERÇÃO DE VALORES NA ENTIDADE GENERO
INSERT INTO 
genero 
VALUES
(NULL, 'Pop'),  
(NULL, 'Jazz'),
(NULL, 'Blues'),
(NULL, 'Hip Hop'),
(NULL, 'Música Clássica'),
(NULL, 'Música Sacra'),
(NULL, 'Reggae'),
(NULL, 'Samba'),
(NULL, 'Country');

select * FROM GENERO;

--  PROCEDURE PARA INSERIR 1 ID NA ENTIDADE ARTISTA

CALL P_INSERIR_ARTISTA('IRON MAIDEN', 1);

SELECT * FROM ARTISTA; 

-- INSERÇÃO DE VALORES NA ENTIDADE ARTISTA
INSERT INTO ARTISTA
VALUES
(NULL, 'Taylor Swift', 2),         -- Pop
(NULL, 'Miles Davis', 3),         -- Jazz
(NULL, 'B.B. King', 4),           -- Blues
(NULL, 'Kendrick Lamar', 5),      -- Hip Hop
(NULL, 'Ludwig van Beethoven', 6),-- Música Clássica
(NULL, 'Bach', 7),                -- Música Sacra
(NULL, 'Bob Marley', 8),          -- Reggae
(NULL, 'Zeca Pagodinho', 9),      -- Samba
(NULL, 'Johnny Cash', 10);        -- Country

--  PROCEDURE PARA INSERIR 1 ID NA ENTIDADE ALBUM

CALL P_INSERIR_ALBUM('BRAVE NEW WORLD', '2000', 1);
SELECT * FROM ALBUM;
-- INSERÇÃO DE VALORES NA ENTIDADE ALBUM

-- Iron Maiden (Rock) - idArtista = 1
INSERT INTO album
VALUES

-- Iron Maiden - IdArtista = 1
(NULL, 'Powerslave', 1984, 1),

-- Taylor Swift (Pop) - idArtista = 2
(NULL, '1989', 2014, 2),
(NULL, 'Midnights', 2022, 2),

-- Miles Davis (Jazz) - idArtista = 3
(NULL, 'Kind of Blue', 1959, 3),
(NULL, 'Bitches Brew', 1970, 3),

-- B.B. King (Blues) - idArtista = 4
(NULL, 'Live at the Regal', 1965, 4),
(NULL, 'Completely Well', 1969, 4),

-- Kendrick Lamar (Hip Hop) - idArtista = 5
(NULL, 'To Pimp a Butterfly', 2015, 5),
(NULL, 'DAMN.', 2017, 5),

-- Beethoven (Clássico) - idArtista = 6
(NULL, 'Symphony No. 5', 1950, 6),
(NULL, 'Symphony No. 9', 1950, 6),

-- Bach (Música Sacra) - idArtista = 7
(NULL, 'Mass in B Minor', 1920, 7),
(NULL, 'St Matthew Passion', 1910, 7),

-- Bob Marley (Reggae) - idArtista = 8
(NULL, 'Exodus', 1977, 8),
(NULL, 'Legend', 1984, 8),

-- Zeca Pagodinho (Samba) - idArtista = 9
(NULL, 'Zeca Pagodinho', 1986, 9),
(NULL, 'Deixa a Vida Me Levar', 2002, 9),

-- Johnny Cash (Country) - idArtista = 10
(NULL, 'At Folsom Prison', 1968, 10),
(NULL, 'American IV: The Man Comes Around', 2002, 10);

SELECT * FROM ALBUM;


--  PROCEDURE PARA INSERIR 1 ID NA ENTIDADE COMPOSITORES
CALL P_INSERIR_COMPOSITORES('Bruce','Dickinson');

INSERT INTO COMPOSITORES
VALUES 
(NULL, 'Adrian', 'Smith'),              -- Powerslave (Iron Maiden)

(NULL, 'Taylor', 'Swift'),              -- 1989 (Taylor Swift)
(NULL, 'Taylor', 'Swift'),              -- Midnights (Taylor Swift)

(NULL, 'Miles', 'Davis'),               -- Kind of Blue (Miles Davis)
(NULL, 'Miles', 'Davis'),               -- Bitches Brew (Miles Davis)

(NULL, 'Riley', 'King'),                 -- Live at the Regal (B.B. King)
(NULL, 'Riley', 'King'),                 -- Completely Well (B.B. King)

(NULL, 'Kendrick', 'Lamar'),             -- To Pimp a Butterfly (Kendrick Lamar)
(NULL, 'Kendrick', 'Lamar'),             -- DAMN. (Kendrick Lamar)

(NULL, 'Ludwig', 'Beethoven'),           -- Symphony No. 5 (Beethoven)
(NULL, 'Ludwig', 'Beethoven'),           -- Symphony No. 9 (Beethoven)

(NULL, 'Johann', 'Bach'),                 -- Mass in B Minor (Bach)
(NULL, 'Johann', 'Bach'),                 -- St Matthew Passion (Bach)

(NULL, 'Bob', 'Marley'),                  -- Exodus (Bob Marley)
(NULL, 'Bob', 'Marley'),                  -- Legend (Bob Marley)

(NULL, 'Zeca', 'Pagodinho'),              -- Zeca Pagodinho (Zeca Pagodinho)
(NULL, 'Zeca', 'Pagodinho'),              -- Deixa a Vida Me Levar (Zeca Pagodinho)

(NULL, 'Johnny', 'Cash'),                  -- At Folsom Prison (Johnny Cash)
(NULL, 'Johnny', 'Cash');                  -- American IV (Johnny Cash)

SELECT * FROM COMPOSITORES;

--  PROCEDURE PARA INSERIR 1 ID NA ENTIDADE MUSICA
CALL P_INSERIR_MUSICA('00:06:18', 'Brave New World', 1, 1);
select * from musica;

-- Álbum 1: Brave New World (Iron Maiden) - Compositores: Bruce Dickinson (1), Adrian Smith (2)

INSERT INTO Musica 
VALUES
(null, '00:04:35', 'The Wicker Man', 1, 1),
(null, '00:06:01', 'Ghost of the Navigator', 1, 2),
(null, '00:07:00', 'Blood Brothers', 1, 1),
(null, '00:05:03', 'The Mercenary', 1, 1),
(null, '00:07:26', 'Dream of Mirrors', 1, 2),
(null, '00:00:48', 'Return of the Jedi', 1, 1),
(null, '00:06:45', 'The Nomad', 1, 1),
(null, '00:06:42', 'Out of the Silent Planet', 1, 2),
(null, '00:03:46', 'Rainmaker', 1, 2);

-- Álbum 2: Powerslave (Iron Maiden)

INSERT INTO Musica  VALUES
(null, '00:04:31', 'Aces High', 2, 1),
(null, '00:06:04', '2 Minutes to Midnight', 2, 2),
(null, '00:04:12', 'Losfer Words (Big ''Orra)', 2, 1),
(null, '00:04:09', 'Flash of the Blade', 2, 2),
(null, '00:05:52', 'The Duellists', 2, 1),
(null, '00:04:17', 'Back in the Village', 2, 1),
(null, '00:06:46', 'Powerslave', 2, 1),
(null, '00:13:45', 'Rime of the Ancient Mariner', 2, 1),
(null, '00:06:23', 'Where Eagles Dare', 2, 2),
(null, '00:05:20', 'King of Twilight', 2, 2);

-- Álbum 3: 1989 (Taylor Swift) - Compositor: Taylor Swift (3)

INSERT INTO Musica 
VALUES
(null, '00:03:55', 'Welcome to New York', 3, 3),
(null, '00:04:31', 'Blank Space', 3, 3),
(null, '00:03:41', 'Style', 3, 3),
(null, '00:04:11', 'Out of the Woods', 3, 3),
(null, '00:03:37', 'All Too Well', 3, 3),
(null, '00:04:01', 'Shake It Off', 3, 3),
(null, '00:04:25', 'I Wish You Would', 3, 3),
(null, '00:03:52', 'Bad Blood', 3, 3),
(null, '00:03:55', 'Wildest Dreams', 3, 3),
(null, '00:03:40', 'Clean', 3, 3);

-- Álbum 4: Midnights (Taylor Swift)

INSERT INTO Musica
VALUES
(null, '00:03:29', 'Lavender Haze', 4, 3),
(null, '00:03:31', 'Maroon', 4, 3),
(null, '00:03:28', 'Anti-Hero', 4, 3),
(null, '00:03:48', 'Snow on the Beach', 4, 3),
(null, '00:04:02', 'You\'re on Your Own, Kid', 4, 3),
(null, '00:03:54', 'Midnight Rain', 4, 3),
(null, '00:03:40', 'Question...?', 4, 3),
(null, '00:03:24', 'Vigilante Shit', 4, 3),
(null, '00:03:39', 'Bejeweled', 4, 3),
(null, '00:04:07', 'Labyrinth', 4, 3);

-- Álbum 5: Kind of Blue (Miles Davis) - Compositor: Miles Davis (4)

INSERT INTO Musica 
VALUES
(null, '00:04:35', 'So What', 5, 4),
(null, '00:09:22', 'Freddie Freeloader', 5, 4),
(null, '00:09:43', 'Blue in Green', 5, 4),
(null, '00:05:37', 'All Blues', 5, 4),
(null, '00:11:33', 'Flamenco Sketches', 5, 4),
(null, '00:07:17', 'Freddie Freeloader (alt)', 5, 4),
(null, '00:06:55', 'Blue Rondo', 5, 4),
(null, '00:05:15', 'Solar', 5, 4),
(null, '00:07:30', 'Freddie Jam', 5, 4),
(null, '00:06:00', 'Miles Groove', 5, 4);

-- Álbum 6: Bitches Brew (Miles Davis)

INSERT INTO Musica 
VALUES
(null, '00:27:00', 'Pharaoh\'s Dance', 6, 4),
(null, '00:20:00', 'Bitches Brew', 6, 4),
(null, '00:11:00', 'Spanish Key', 6, 4),
(null, '00:12:00', 'Sanctuary', 6, 4),
(null, '00:15:00', 'John McLaughlin', 6, 4),
(null, '00:10:00', 'Miles Davis Jam', 6, 4),
(null, '00:08:00', 'In a Silent Way', 6, 4),
(null, '00:09:00', 'Miles Davis Reprise', 6, 4),
(null, '00:05:00', 'Jazz Jam', 6, 4),
(null, '00:07:00', 'Classic Miles', 6, 4);

-- Álbum 7: Live at the Regal (B.B. King) - Compositor: Riley King (5)

INSERT INTO Musica 
VALUES
(null, '00:05:00', 'Every Day I Have the Blues', 7, 5),
(null, '00:04:30', 'Sweet Little Angel', 7, 5),
(null, '00:03:40', 'How Blue Can You Get', 7, 5),
(null, '00:06:00', 'Woke Up This Morning', 7, 5),
(null, '00:04:50', 'Please Love Me', 7, 5),
(null, '00:05:20', '3 O\'Clock Blues', 7, 5),
(null, '00:06:10', 'Goin\' Down Slow', 7, 5),
(null, '00:04:15', 'You Upset Me Baby', 7, 5),
(null, '00:05:30', 'Don\'t Answer the Door', 7, 5),
(null, '00:04:05', 'You Know I Love You', 7, 5);

-- Álbum 8: Completely Well (B.B. King)

INSERT INTO Musica
VALUES
(null, '00:03:15', 'I Got Some Help I Don\'t Need', 8, 5),
(null, '00:04:25', 'Reconsider Baby', 8, 5),
(null, '00:05:10', 'Walking Dr. Bill', 8, 5),
(null, '00:06:00', 'Hummingbird', 8, 5),
(null, '00:04:50', 'You Done Lost Your Good Thing Now', 8, 5),
(null, '00:04:05', 'Nothing to Lose', 8, 5),
(null, '00:03:55', 'Neighborhood Affair', 8, 5),
(null, '00:05:20', 'Help the Poor', 8, 5),
(null, '00:04:40', 'Blind Love', 8, 5),
(null, '00:03:35', 'Same Old Blues', 8, 5);

-- Álbum 9: To Pimp a Butterfly (Kendrick Lamar) - Compositor: Kendrick Lamar (6)

INSERT INTO Musica 
VALUES
(null, '00:04:30', 'Wesley\'s Theory', 9, 6),
(null, '00:05:12', 'For Free?', 9, 6),
(null, '00:04:10', 'King Kunta', 9, 6),
(null, '00:03:53', 'Institutionalized', 9, 6),
(null, '00:04:28', 'These Walls', 9, 6),
(null, '00:03:45', 'U', 9, 6),
(null, '00:04:15', 'Alright', 9, 6),
(null, '00:04:00', 'For Sale?', 9, 6),
(null, '00:04:55', 'Momma', 9, 6),
(null, '00:05:05', 'Hood Politics', 9, 6);

-- Álbum 10: DAMN. (Kendrick Lamar)

INSERT INTO Musica 
VALUES
(null, '00:04:30', 'BLOOD.', 10, 6),
(null, '00:03:55', 'DNA.', 10, 6),
(null, '00:04:12', 'YAH.', 10, 6),
(null, '00:03:56', 'ELEMENT.', 10, 6),
(null, '00:04:30', 'FEEL.', 10, 6),
(null, '00:04:45', 'LOYALTY.', 10, 6),
(null, '00:03:50', 'PRIDE.', 10, 6),
(null, '00:04:15', 'HUMBLE.', 10, 6),
(null, '00:04:00', 'LUST.', 10, 6),
(null, '00:04:10', 'XXX.', 10, 6);

-- Álbum 11: Symphony No. 5 (Ludwig Beethoven) - Compositor: Ludwig Beethoven (7)

INSERT INTO Musica 
VALUES
(null, '00:07:20', 'Allegro con brio', 11, 7),
(null, '00:10:15', 'Andante con moto', 11, 7),
(null, '00:08:30', 'Scherzo: Allegro', 11, 7),
(null, '00:09:45', 'Adagio cantabile', 11, 7),
(null, '00:06:55', 'Rondo: Allegro', 11, 7),
(null, '00:07:40', 'Tema e Variazioni', 11, 7),
(null, '00:11:00', 'Finale: Presto', 11, 7),
(null, '00:09:10', 'Introduzione', 11, 7),
(null, '00:06:50', 'Allegretto', 11, 7),
(null, '00:08:20', 'Coda', 11, 7);

-- Álbum 12: Symphony No. 9 (Ludwig Beethoven) - Compositor: Ludwig Beethoven (7)

INSERT INTO Musica 
VALUES
(null, '00:08:30', 'Allegro ma non troppo', 12, 7),
(null, '00:10:05', 'Scherzo: Molto vivace', 12, 7),
(null, '00:09:15', 'Adagio molto e cantabile', 12, 7),
(null, '00:07:55', 'Presto - Allegro assai', 12, 7),
(null, '00:06:30', 'Ode to Joy', 12, 7),
(null, '00:08:20', 'Finale: Choral', 12, 7),
(null, '00:07:45', 'Molto vivace', 12, 7),
(null, '00:09:10', 'Maestoso', 12, 7),
(null, '00:08:00', 'Andante con moto', 12, 7),
(null, '00:06:55', 'Allegretto scherzando', 12, 7);

-- Álbum 13: Mass in B Minor (Johann Bach) - Compositor: Johann Bach (8)

INSERT INTO Musica 
VALUES
(null, '00:05:20', 'Kyrie Eleison', 13, 8),
(null, '00:06:10', 'Gloria in Excelsis Deo', 13, 8),
(null, '00:07:00', 'Credo in unum Deum', 13, 8),
(null, '00:05:45', 'Sanctus', 13, 8),
(null, '00:06:50', 'Benedictus', 13, 8),
(null, '00:04:55', 'Agnus Dei', 13, 8),
(null, '00:07:15', 'Et in Spiritum Sanctum', 13, 8),
(null, '00:05:30', 'Qui Tollis Peccata Mundi', 13, 8),
(null, '00:06:05', 'Domine Deus', 13, 8),
(null, '00:07:20', 'Cum Sancto Spiritu', 13, 8);

-- Álbum 14: St Matthew Passion (Johann Bach) - Compositor: Johann Bach (8)

INSERT INTO Musica 
VALUES
(null, '00:07:00', 'Kommt, ihr Töchter, helft mir klagen', 14, 8),
(null, '00:08:25', 'Blute nur, du liebes Herz', 14, 8),
(null, '00:06:50', 'Erbarme dich', 14, 8),
(null, '00:05:55', 'Ich will bei meinem Jesu wachen', 14, 8),
(null, '00:07:10', 'Mache dich, mein Herze, rein', 14, 8),
(null, '00:06:20', 'Kreuzige, kreuzige', 14, 8),
(null, '00:07:35', 'Wir setzen uns mit Tränen nieder', 14, 8),
(null, '00:05:40', 'Es ist vollbracht', 14, 8),
(null, '00:07:00', 'Ich folge dir gleichfalls', 14, 8),
(null, '00:06:45', 'Wir müssen durch viel Trübsal', 14, 8);

-- Álbum 15: Exodus (Bob Marley) - Compositor: Bob Marley (9)

INSERT INTO Musica 
VALUES
(null, '00:07:40', 'Natural Mystic', 15, 9),
(null, '00:04:11', 'So Much Trouble in the World', 15, 9),
(null, '00:04:02', 'Exodus', 15, 9),
(null, '00:04:17', 'Jamming', 15, 9),
(null, '00:03:54', 'Waiting in Vain', 15, 9),
(null, '00:03:33', 'Turn Your Lights Down Low', 15, 9),
(null, '00:04:15', 'Three Little Birds', 15, 9),
(null, '00:03:45', 'One Love / People Get Ready', 15, 9),
(null, '00:03:50', 'Guiltiness', 15, 9),
(null, '00:03:20', 'Coming in from the Cold', 15, 9);

-- Álbum 16: Legend (Bob Marley) - Compositor: Bob Marley (9)

INSERT INTO Musica 
VALUES
(null, '00:03:53', 'Is This Love', 16, 9),
(null, '00:04:11', 'No Woman, No Cry', 16, 9),
(null, '00:03:35', 'Could You Be Loved', 16, 9),
(null, '00:03:30', 'Three Little Birds', 16, 9),
(null, '00:04:12', 'Buffalo Soldier', 16, 9),
(null, '00:03:45', 'Get Up, Stand Up', 16, 9),
(null, '00:04:05', 'Stir It Up', 16, 9),
(null, '00:04:20', 'Waiting in Vain', 16, 9),
(null, '00:03:55', 'Redemption Song', 16, 9),
(null, '00:04:08', 'One Love / People Get Ready', 16, 9);

-- Álbum 17: Zeca Pagodinho (Zeca Pagodinho) - Compositor: Zeca Pagodinho (10)

INSERT INTO Musica 
VALUES
(null, '00:04:05', 'Deixa a Vida Me Levar', 17, 10),
(null, '00:03:58', 'Caviar', 17, 10),
(null, '00:04:30', 'Verdade', 17, 10),
(null, '00:05:00', 'Judia de Mim', 17, 10),
(null, '00:03:45', 'Maneiras', 17, 10),
(null, '00:04:15', 'Vai Vadiar', 17, 10),
(null, '00:03:55', 'Agoniza Mas Não Morre', 17, 10),
(null, '00:04:20', 'Pagode da Dona Dora', 17, 10),
(null, '00:03:35', 'Foi Um Rio Que Passou em Minha Vida', 17, 10),
(null, '00:04:00', 'Espelho', 17, 10);
-- Álbum 18: Deixa a Vida Me Levar (Zeca Pagodinho) - Compositor: Zeca Pagodinho (10)

INSERT INTO Musica
VALUES
(null, '00:03:58', 'Deixa a Vida Me Levar', 18, 10),
(null, '00:04:05', 'Dia de Sol', 18, 10),
(null, '00:03:50', 'Pagode da Vila', 18, 10),
(null, '00:04:10', 'Hoje Eu Quero Sambar', 18, 10),
(null, '00:03:40', 'Samba do Arnesto', 18, 10),
(null, '00:04:15', 'Coração Radiante', 18, 10),
(null, '00:03:55', 'Velha Senhora', 18, 10),
(null, '00:04:20', 'Deixa a Vida Me Levar (versão ao vivo)', 18, 10),
(null, '00:03:35', 'É o Amor', 18, 10),
(null, '00:04:00', 'Garota Sangue Bom', 18, 10);

-- Álbum 19: At Folsom Prison (Johnny Cash) - Compositor: Johnny Cash (11)

INSERT INTO Musica 
VALUES
(null, '00:02:45', 'Folsom Prison Blues', 19, 11),
(null, '00:03:20', 'Dark as the Dungeon', 19, 11),
(null, '00:02:55', 'I Still Miss Someone', 19, 11),
(null, '00:03:05', 'Cocaine Blues', 19, 11),
(null, '00:03:10', '25 Minutes to Go', 19, 11),
(null, '00:02:50', 'Orange Blossom Special', 19, 11),
(null, '00:02:30', 'The Long Black Veil', 19, 11),
(null, '00:03:15', 'Jackson', 19, 11),
(null, '00:03:40', 'Give My Love to Rose', 19, 11),
(null, '00:03:00', 'Green, Green Grass of Home', 19, 11);

-- Álbum 20: American IV (Johnny Cash) - Compositor: Johnny Cash (11)

INSERT INTO Musica 
VALUES
(null, '00:04:35', 'Hurt', 20, 11),
(null, '00:02:55', 'God’s Gonna Cut You Down', 20, 11),
(null, '00:03:45', 'The Man Comes Around', 20, 11),
(null, '00:03:15', 'Personal Jesus', 20, 11),
(null, '00:04:10', 'Bridge Over Troubled Water', 20, 11),
(null, '00:03:20', 'I Hung My Head', 20, 11),
(null, '00:04:05', 'Give My Love to Rose', 20, 11),
(null, '00:03:30', 'First Time Ever I Saw Your Face', 20, 11),
(null, '00:03:50', 'Danny Boy', 20, 11),
(null, '00:04:00', 'Tennessee Stud', 20, 11);

select * FROM MUSICA;

-- PROCEDURE PARA INSERIR VALOR NO ID DA TABELA PLAYLISTS 1
call P_INSERIR_PLAYLISTS('PLAYLIST1');

-- INSERIR VALORES NA TABELA PRAYLISTS
INSERT INTO PLAYLISTS
VALUES

(NULL, 'PLAYLIST2'),
(NULL, 'PLAYLIST3'),
(NULL, 'PLAYLIST4');

select * FROM playlists;

CALL P_INSERIR_MUSICA_PLAYLIST(1, 1);

SELECT * FROM MUSICA_PLAYLIST;

-- INSERIR VALORES NA PLAYLIST 1
INSERT INTO MUSICA_PLAYLIST 
VALUES 
(3, 1),
(21, 1),
(41, 1),
(61, 1),
(81, 1),
(101, 1),
(121, 1),
(141, 1),
(161, 1);

-- INSERIR VALORES NA PLAYLIST 2
INSERT INTO MUSICA_PLAYLIST 
VALUES 
(2, 2),
(6, 2),
(22, 2),
(42, 2),
(62, 2),
(82, 2),
(102, 2),
(122, 2),
(142, 2),
(162, 2);

-- INSERIR VALORES NA PLAYLIST 3
INSERT INTO MUSICA_PLAYLIST 
VALUES 
(4, 3),
(9, 3),
(23, 3),
(43, 3),
(63, 3),
(83, 3),
(103, 3),
(123, 3),
(143, 3),
(163, 3);


-- INSERIR VALORES NA PLAYLIST 4
INSERT INTO MUSICA_PLAYLIST 
VALUES 
(5, 4),
(12, 4),
(24, 4),
(44, 4),
(64, 4),
(84, 4),
(104, 4),
(124, 4),
(144, 4),
(164, 4);
