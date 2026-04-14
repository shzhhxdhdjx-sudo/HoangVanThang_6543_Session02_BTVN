use cntt6;

create table book (
	book_id char(5) primary key,
    book_name varchar(200) not null,
    quantity int check (quantity >= 0),
    rent decimal (10,2) default 5000
);
drop table borrow_book;
create table borrow_book(
	borrow_book_id int auto_increment,
    book_id char(5) not null,
    book_date timestamp default current_timestamp,
    primary key(borrow_book_id),
    foreign key(book_id) references book(book_id) 
);

alter table book
add column import_date date;