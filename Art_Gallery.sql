create database ArtGallery;
use ArtGallery;

create table Artist(artist_ID int identity(1,1) primary key,
					artist_Name varchar (100) not null,
					artist_Surname varchar (200) not null);

select * from Artist;

create table Genre(genre_ID int identity(100,1) primary key,
				   genre_Description varchar (500) not null);

select * from Genre;

create table Artwork(artwork_ID int identity(200, 1) primary key, 
					 artwork_Title varchar (100) not null,
					 artist_ID int,
					 genre_ID int,
					 foreign key (artist_ID) references Artist (artist_ID),
					 foreign key (genre_ID) references Genre (genre_ID));

select * from Artwork;

create table Exhibition(exhibition_ID int identity(10,1) primary key,
						exhibition_description varchar (500) not null);

select * from Exhibition;

create table Entry(entry_ID int identity(1,1) primary key,
				   artwork_ID int, 
				   exhibition_ID int,
				   foreign key (artwork_ID) references Artwork (artwork_ID),
				   foreign key (exhibition_ID) references Exhibition (exhibition_ID));

select * from Entry; 

insert into Artist(artist_Name, artist_Surname)
values('Happiness', 'Smith'),
	  ('Samantha', 'Zulu'),
	  ('Siphosethu', 'King'),
	  ('Moon', 'Ndlovu'),
	  ('Brian', 'Elephant');

insert into Genre(genre_Description)
values('History Painting: Illustrates the historical, mythological and religious events.'),
      ('Marine: Captures the open sea, oceans, coastlines and ships.'),
	  ('Landscape: Captures natural scenary (mountains, rivers and forests)'),
	  ('Still Life: Focuses on inanimate objects (fruit, flowers and household items)');

insert into Artwork(artwork_Title, artist_ID, genre_ID)
values ('Weeping Men', 1,100),
	   ('Past Lives', 1,100),
	   ('WW5', 2,100),
	   ('Two People', 1,100),
	   ('Gregory and I ', 1,100),
	   ('Portrait of Renda Moor', 2,100),

	   ('The Great Waters', 3,101),
	   ('Sunken Ship', 5,101),
	   ('Sea Life', 3,101),
	   ('Under the Sea', 5,101),
	   ('Ocean Waves', 3,101),

	   ('Open Life', 2,102),
	   ('Still Night', 2,102),
	   ('Red Canna', 2,102),
	   ('Farm with Pigs', 4,102),
	   ('Water Lillies', 4,102),
	   ('Open Veld', 2,102),

	   ('Flower Vase', 5,103),
	   ('Fruits in a Basket', 5,103),
	   ('Grass', 2,103),
	   ('Lemons to Lemonade', 4,103),
	   ('Cheers Around', 2,103),
	   ('Bakes Goods', 5,103);

insert into Exhibition(exhibition_description)
values ('Explore our history exhibition'),
	   ('Modern Masters Exhibition'),
	   ('Surrealism: Dreams and Reality'),
	   ('Nature and Art Exhibition'),
	   ('Art in the Digital Age'),
	   ('Mixed genre art show'),
	   ('Women in art showcase'),
	   ('International art show 2026'),
	   ('Contemporary Art Fair 2026'),
	   ('Portrait Gallery 2026'),
	   ('Tell a story exhibition'),
	   ('Life appreciation exhibition'),
	   ('State of the art exhibition'),
	   ('Water portraits exhibition'),
	   ('Painting Exhibition 2026'),
	   ('Show your art exhibition'),
	   ('African Art Exhibition');

insert into Entry(artwork_ID, exhibition_ID)
values (200, 10), (200, 20), (200, 26),
	   (206, 13), (206, 23),
	   (201, 26), (201, 10), 
	   (202, 20),
	   (203, 16), (203, 24),
	   (204, 17), (200, 20), 
	   (205, 10), (205, 25),
	   (209, 23), (209, 25), 
	   (210, 23), 
	   (207, 20), (207, 21),
	   (208, 17), (208, 22),

	   (211, 11), (211, 15),
	   (212, 12), (212, 14),
	   (213, 18), 
	   (214, 16), (214, 20),
	   (215, 13), (215, 19), 
	   (216, 22),
	   (217, 13), (217, 25), 
	   (218, 16), 
	   (219, 13), (219, 19), 
	   (220, 18), 
	   (221, 20), 
	   (222, 18);


update Artist
set artist_Surname = 'Star'
where artist_ID = 1;

delete from Entry
where artwork_ID = 219 and exhibition_ID = 19;


select Artwork.artwork_Title as 'Artwork Title',
CONCAT (Artist.artist_Name,' ', Artist.artist_Surname) as 'Artist',
Genre.genre_Description as 'Genre'
from Artwork
inner join Artist on Artwork.artist_ID = Artist.artist_ID
inner join Genre on Artwork.genre_ID = Genre.genre_ID
order by Genre.genre_Description ASC,
Artwork.artwork_Title ASC;


select Genre.genre_Description as 'Genre',
count (Artwork.Artwork_ID) as 'Number of Artworks'
from Genre
left join Artwork on Genre.genre_ID = Artwork.genre_ID
group  by Genre.genre_ID, Genre.genre_Description
order by COUNT (Artwork.artwork_ID) DESC;

select Exhibition.exhibition_description as 'Exhibition',
COUNT (Entry.artwork_ID) as 'Number of Artworks'
from Exhibition
inner join Entry on Exhibition.exhibition_ID= Entry.exhibition_ID
group by Exhibition.exhibition_ID, Exhibition.exhibition_description
having COUNT (Entry.artwork_ID) >=5
order by COUNT(Entry.artwork_ID) DESC;


select Artwork.artwork_Title as 'Artwork Title',
CONCAT(Artist.artist_Name, ' ', Artist.artist_Surname) as 'Artist',
Genre.genre_Description as 'Genre',
Exhibition.exhibition_description as 'Exhibition'
from Artwork
inner join Artist on Artwork.artist_ID = Artist.artist_ID
inner join Genre on Artwork.genre_ID = Genre.genre_ID
inner join Entry on Artwork.artwork_ID = Entry.artwork_ID
inner join Exhibition on  Entry.exhibition_ID = Exhibition.exhibition_ID
order by Artwork.artwork_Title, Exhibition.exhibition_description;



