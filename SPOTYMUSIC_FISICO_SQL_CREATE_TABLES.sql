create database spotymusic_114;
use spotymusic_114;
DROP DATABASE spotymusic_114;

create table genero (
IdGenero int primary key auto_increment,
NomeGenero varchar(30) not null
); 

create table Artista (
idArtista int primary key auto_increment,
NomeArtista varchar(30) not null,
fk_genero int,
foreign key (fk_genero) references genero (IdGenero) on delete cascade
);


create table album (
IdAlbum int primary key auto_increment,
TituloAlbum varchar(40) not null,
AnoLancamento year not null,
fk_Artista int, 
foreign key (fk_Artista) references Artista (IdArtista) on delete cascade
);

create table compositores (
IdCompositor int primary key auto_increment,
NomeCompositor varchar (40) not null,
SobreNomeCompositor varchar (40)
);

create table Musica (
IdMusica int primary key auto_increment,
Duracao Time not null,
NomeMusica varchar (50) not null,
fk_Album int,
fk_Compositor int,
foreign key (fk_Album) references Album (IdAlbum) on delete cascade,
foreign key (fk_Compositor) references compositores (IdCompositor) on delete cascade
);

create table Playlists (
IdPlaylist int primary key auto_increment,
Playlist varchar (40) not null
);

create table Musica_Playlist (
Fk_Musica int,
Fk_Playlist int,
primary key ( Fk_Musica, Fk_Playlist),
foreign key (Fk_Musica) references Musica (IdMusica) on delete cascade,
foreign key (Fk_Playlist) references Playlists (IdPlaylist) on delete cascade
);

CREATE TABLE BKPGENERO(
IDBKPGENERO INT primary key auto_increment,
NomeGenero varchar(30) not null
);

CREATE TABLE BKPARTISTA(
IDBKPARTISTA INT primary key auto_increment,
NomeArtista varchar(30) not null,
fk_GENERO int
);

create table BKPALBUM (
IDBKPALBUM int primary key auto_increment,
TituloAlbum varchar(40) not null,
AnoLancamento year not null,
fk_ARTISTA int
);

create table BKPMUSICA (
IDBKPMUSICA int primary key auto_increment,
Duracao Time not null,
NomeMusica varchar (50) not null,
fk_ALBUM int,
fk_COMPOSITOR int
);

create table BKPCOMPOSITORES (
IDBKPCOMPOSITORES int primary key auto_increment,
NomeCompositor varchar (40) not null,
SobreNomeCompositor varchar (40)
);

create table BKPPLAYLISTS (
IDBKPPLAYLISTS int primary key auto_increment,
Playlist varchar (40) not null
);

create table BKPMUSICA_PLAYLIST (
Fk_MUSICA int,
Fk_PLAYLIST int
);

CREATE table DELETE_BKBMUSICA (
IDDELETE_BKBMUSICA int primary key auto_increment,
Duracao Time not null,
NomeMusica varchar (50) not null,
fk_ALBUM int,
fk_COMPOSITOR int
);