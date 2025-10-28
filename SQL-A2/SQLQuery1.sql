create table Persons (
    name varchar(50)
);

insert into Persons (Name) values
('suresh'),
('suresh kumar'),
('suresh'),
('surej'),
('suresha'),
('sureshwar'),
('sourish'),
('saurabh'),
('ramesh'),
('naresh'),
('dinesh'),
('suresa'),
('suresch'),
('sureish'),
('sureshh');

SELECT 
    name,
    soundex(name) AS SoundexCode,
    difference(name, 'suresh') AS SimilarityScore
from Persons
where difference(name, 'suresh') >= 2
order by SimilarityScore desc;
