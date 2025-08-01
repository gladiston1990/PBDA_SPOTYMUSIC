USE spotymusic_114;

Select user from mysql.user;

CREATE USER 'helio@localhost' identified by '@12345';
CREATE USER 'yohanna@localhost' identified by '@12345';
CREATE USER 'filomena@localhost' identified by '@12345';

Grant create, insert
On  spotymusic_114.*
To 'helio@localhost';

Grant select, delete
On spotymusic_114.*
To 'yohanna@localhost';

Grant update, select, drop
On spotymusic_114.*
To 'filomena@localhost';

flush privileges; -- comando para rodar o privilégio de imidiato