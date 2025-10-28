create table Numbers_data (number int)

insert into Numbers_data values (7859), (6897), (9875), (8659), (7600), (7550)

--Maximum Number
select top 1 * from Numbers_data order by number desc

--Minimum Number
select top 1 * from Numbers_data order by number

--or

select * from Numbers_data where number >= all (select number from Numbers_data)--max

select * from Numbers_data where number <= all (select number from Numbers_data)--min
