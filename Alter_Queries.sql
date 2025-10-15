-- alter table user modify column name varchar(150);
-- alter table user modify column email varchar(150) after id;
alter table user modify column date_of_birth timestamp first;
select * from user