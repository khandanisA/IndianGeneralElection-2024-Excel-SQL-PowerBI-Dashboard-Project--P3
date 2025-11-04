---Creating Database.
create database loksabha2024_db

---Creating table and Importing Data into table from CSV file.

--Create table states.
create table states(State_ID varchar(5) primary key,
                    State varchar(40) not null
					
--Import data into states table.
copy states(State_ID,State)
from 'C:\\Users\\MD DANISH KHAN\\OneDrive\\Desktop\\data analysis 2024 indian general election\\states.csv'
delimiter ','
csv header;

--Create table partywise_results.
create table partywise_results(Party_ID int primary key,
                               Party varchar(80) not null,
							   Won int not null
							   );
							   
--Import data into partywise_results table.
copy partywise_results(Party_ID,Party,Won)
from 'C:\\Users\\MD DANISH KHAN\\OneDrive\\Desktop\\data analysis 2024 indian general election\\partywise_results.csv'
delimiter ','
csv header;

--Create table constituencywise_details.
create table constituencywise_details(constituencywise_details_id serial primary key,
                                      Candidates varchar(70) not null,
									  Party varchar(60) not null,
									  EVM_Votes int not null,
									  Postal_Votes int not null,
									  Total_Votes int not null,
									  Percentage_of_Votes numeric(5,2) not null,
									  Constituency_ID varchar(5) not null
									  );

--Import data into table constituencywise_details.	
copy constituencywise_details(constituencywise_details_id,Candidates,Party,EVM_Votes,Postal_Votes,
                              Total_Votes,Percentage_of_Votes,Constituency_ID)		
from 'C:\\Users\\MD DANISH KHAN\\OneDrive\\Desktop\\data analysis 2024 indian general election\\constituencywise_details.csv'
delimiter ','
csv header;

--Create table statewise_results.
create table statewise_results(Parliament_Constituency varchar(40) primary key,
                               Constituency varchar(30) not null,
							   Const_Number int not null,
							   Leading_Candidate varchar(60) not null,
							   Trailing_Candidate varchar(50),
							   Margin int,
							   Status varchar(15) not null,
							   State_ID varchar(5) not null,
							   foreign key(state_id) references states(state_id)
							   );

--Import data into statewise_results table.
copy statewise_results(parliament_constituency,Constituency,Const_Number,Leading_Candidate,Trailing_Candidate,Margin,Status,State_ID)
from 'C:\\Users\\MD DANISH KHAN\\OneDrive\\Desktop\\data analysis 2024 indian general election\\statewise_results.csv'
delimiter ','
csv header;

--Create table constituencywise_results.
create table constituencywise_results(S_No int not null,
                                      Parliament_Constituency varchar(30) not null,
									  Constituency_Name varchar(30) not null,
									  Winning_Candidate varchar(60) not null,
									  Total_Votes int not null,
									  Margin int not null,
									  Constituency_ID varchar(5) not null,
									  Party_ID int not null,
									  foreign key(Parliament_Constituency) references statewise_results(Parliament_Constituency),
									  foreign key(Party_ID) references partywise_results(Party_ID)
									  );
									  
--Import data into constituencywise_results table.
copy constituencywise_results(S_No,Parliament_Constituency,Constituency_Name,Winning_Candidate,Total_Votes,
							  Margin,Constituency_ID,Party_ID)
from 'C:\\Users\\MD DANISH KHAN\\OneDrive\\Desktop\\data analysis 2024 indian general election\\constituencywise_results.csv'	
delimiter ','
csv header;

---------------------INDIA GENERAL ELECTIONS RESULT ANALYSIS 2024--------------------

---Q1:Find the total seats to be contested in India General Election 2024.
select count(*) as Total_number_Of_seats from constituencywise_results;

---Q2:What is the total number of seats available for elections in each state.
select s.state,
       count(*) as number_of_seats_available
from statewise_results str
join states s 
on str.state_id=s.state_id
group by s.state
order by number_of_seats_available desc;

---Q3:Write an SQL query to find the total number of seats won by NDA and I.N.D.I.A alliance parties from the table.

--To find the the total number of seats of NDA alliance.
select sum(won) as total_NDA_alliance_seats
from partywise_results
where party in ('AJSU Party - AJSUP',
                'Apna Dal (Soneylal) - ADAL',
                'Asom Gana Parishad - AGP',
                'Bharatiya Janata Party - BJP',
                'Hindustani Awam Morcha (Secular) - HAMS',
                'Janasena Party - JnP',
                'Janata Dal  (Secular) - JD(S)',
                'Janata Dal  (United) - JD(U)',
                'Lok Janshakti Party(Ram Vilas) - LJPRV',
                'Nationalist Congress Party - NCP',
                'Rashtriya Lok Dal - RLD',
                'Shiv Sena - SHS',
                'Sikkim Krantikari Morcha - SKM',
                'Telugu Desam - TDP',
                'United Peoples Party, Liberal - UPPL'
				);
---------------------Another Metod--------------------
select sum(case
               when party in('AJSU Party - AJSUP',
                             'Apna Dal (Soneylal) - ADAL',
                             'Asom Gana Parishad - AGP',
                             'Bharatiya Janata Party - BJP',
                             'Hindustani Awam Morcha (Secular) - HAMS',
                             'Janasena Party - JnP',
                             'Janata Dal  (Secular) - JD(S)',
                             'Janata Dal  (United) - JD(U)',
                             'Lok Janshakti Party(Ram Vilas) - LJPRV',
                             'Nationalist Congress Party - NCP',
                             'Rashtriya Lok Dal - RLD',
                             'Shiv Sena - SHS',
                             'Sikkim Krantikari Morcha - SKM',
                             'Telugu Desam - TDP',
                             'United Peoples Party, Liberal - UPPL'
							 )
							 then won else 0 
			end) as total_NDA_alliance_seats
from partywise_results;							

--To find the the total number of seats of I.N.D.I.A alliance.
select sum(won) as "total_i.n.d.i.a_alliance_seats"
from partywise_results
where party in ('Aam Aadmi Party - AAAP',
                'All India Trinamool Congress - AITC',
                'Communist Party of India  (Marxist) - CPI(M)',
                'Communist Party of India  (Marxist-Leninist)  (Liberation) - CPI(ML)(L)',
                'Communist Party of India - CPI',
                'Dravida Munnetra Kazhagam - DMK',
                'Indian National Congress - INC',
                'Indian Union Muslim League - IUML',
                'Jammu & Kashmir National Conference - JKN',
                'Jharkhand Mukti Morcha - JMM',
                'Kerala Congress - KEC',
                'Marumalarchi Dravida Munnetra Kazhagam - MDMK',
                'Nationalist Congress Party Sharadchandra Pawar - NCPSP',
                'Rashtriya Janata Dal - RJD',
                'Rashtriya Loktantrik Party - RLTP',
                'Revolutionary Socialist Party - RSP',
                'Samajwadi Party - SP',
                'Shiv Sena (Uddhav Balasaheb Thackrey) - SHSUBT',
                'Viduthalai Chiruthaigal Katchi - VCK',
                'Bharat Adivasi Party - BHRTADVSIP'
				);

---------------------Another Metod--------------------
select sum( case
                when party in('Aam Aadmi Party - AAAP',
                              'All India Trinamool Congress - AITC',
                              'Communist Party of India  (Marxist) - CPI(M)',
                              'Communist Party of India  (Marxist-Leninist)  (Liberation) - CPI(ML)(L)',
                              'Communist Party of India - CPI',
                              'Dravida Munnetra Kazhagam - DMK',
                              'Indian National Congress - INC',
                              'Indian Union Muslim League - IUML',
                              'Jammu & Kashmir National Conference - JKN',
                              'Jharkhand Mukti Morcha - JMM',
                              'Kerala Congress - KEC',
                              'Marumalarchi Dravida Munnetra Kazhagam - MDMK',
                              'Nationalist Congress Party Sharadchandra Pawar - NCPSP',
                              'Rashtriya Janata Dal - RJD',
                              'Rashtriya Loktantrik Party - RLTP',
                              'Revolutionary Socialist Party - RSP',
                              'Samajwadi Party - SP',
                              'Shiv Sena (Uddhav Balasaheb Thackrey) - SHSUBT',
                              'Viduthalai Chiruthaigal Katchi - VCK',
                              'Bharat Adivasi Party - BHRTADVSIP')
				then won else 0		
			end) as "total_i.n.d.i.a_alliance_seats"
from partywise_results;

---To add a new column alliance in partywise_results table. 
alter table partywise_results
add column alliance varchar(10);

---Update data into alliance column.
--For NDA
update partywise_results
set alliance='NDA' where party in    ('AJSU Party - AJSUP',
                             'Apna Dal (Soneylal) - ADAL',
                             'Asom Gana Parishad - AGP',
                             'Bharatiya Janata Party - BJP',
                             'Hindustani Awam Morcha (Secular) - HAMS',
                             'Janasena Party - JnP',
                             'Janata Dal  (Secular) - JD(S)',
                             'Janata Dal  (United) - JD(U)',
                             'Lok Janshakti Party(Ram Vilas) - LJPRV',
                             'Nationalist Congress Party - NCP',
                             'Rashtriya Lok Dal - RLD',
                             'Shiv Sena - SHS',
                             'Sikkim Krantikari Morcha - SKM',
                             'Telugu Desam - TDP',
                             'United Peoples Party, Liberal - UPPL'
							 );

--For I.N.D.I.A
update partywise_results
set alliance='I.N.D.I.A'
         where party in      ('Aam Aadmi Party - AAAP',
                              'All India Trinamool Congress - AITC',
                              'Communist Party of India  (Marxist) - CPI(M)',
                              'Communist Party of India  (Marxist-Leninist)  (Liberation) - CPI(ML)(L)',
                              'Communist Party of India - CPI',
                              'Dravida Munnetra Kazhagam - DMK',
                              'Indian National Congress - INC',
                              'Indian Union Muslim League - IUML',
                              'Jammu & Kashmir National Conference - JKN',
                              'Jharkhand Mukti Morcha - JMM',
                              'Kerala Congress - KEC',
                              'Marumalarchi Dravida Munnetra Kazhagam - MDMK',
                              'Nationalist Congress Party Sharadchandra Pawar - NCPSP',
                              'Rashtriya Janata Dal - RJD',
                              'Rashtriya Loktantrik Party - RLTP',
                              'Revolutionary Socialist Party - RSP',
                              'Samajwadi Party - SP',
                              'Shiv Sena (Uddhav Balasaheb Thackrey) - SHSUBT',
                              'Viduthalai Chiruthaigal Katchi - VCK',
                              'Bharat Adivasi Party - BHRTADVSIP'
							  );

--To deal with null.
update partywise_results
set alliance='Others'
where alliance is null;

---Q4:Write an SQL query to find the total number of seats won by each political party.
select party,
       won as number_of_seats
from partywise_results
order by number_of_seats desc;

---Q5:Find the winning candidate’s name, their party name, total votes, and the margin of victory for a specific state and constituency.
select cwr.winning_candidate as winning_candidate,
       pwr.party as party,
       cwr.total_votes as total_votes,
	   cwr.margin as winning_margin,
	   s.state as state,
	   cwr.constituency_name as constituency_name
from constituencywise_results cwr
join statewise_results swr on cwr.parliament_constituency=swr.parliament_constituency
join partywise_results pwr on cwr.party_id=pwr.party_id
join states s on swr.state_id=s.state_id;

---Q6:Find the distribution of EVM votes versus postal votes for all candidates in a specific constituency.
select cwd.candidates as candiate,
       cwd.party as party,
       cwd.evm_votes as evm_votes,
	   cwd.postal_votes as postal_votes,
	   cwd.total_votes as total_votes,
	   cwr.constituency_name as constituency
from constituencywise_details cwd
join constituencywise_results cwr 
on cwd.constituency_id=cwr.constituency_id
order by cwd.evm_votes desc;

---Q7:Which candidate received the highest number of EVM votes in each constituency (show only the Top 10 constituencies)?
select cwd.candidates as candiate,
       cwd.party as party,
       cwd.evm_votes as evm_votes,
	   cwd.postal_votes as postal_votes,
	   cwd.total_votes as total_votes,
	   cwr.constituency_name as constituency
from constituencywise_details cwd
join constituencywise_results cwr 
on cwd.constituency_id=cwr.constituency_id
order by cwd.evm_votes desc
limit 10;

---Q8:Which party alliance (NDA, I.N.D.I.A, or OTHER) won the most seats across all states?
select alliance,
       sum(won) as number_of_seats
from partywise_results
group by alliance
order by number_of_seats desc;

---Q9:Which parties won the most seats in a State, and how many seats did each party win?
select s.state,
       pwr.party,
	   count(cwr.parliament_constituency) as number_of_seats
from constituencywise_results cwr
join statewise_results swr on cwr.parliament_constituency=swr.parliament_constituency
join partywise_results pwr on cwr.party_id=pwr.party_id
join states s on swr.state_id=s.state_id
group by s.state,pwr.party
order by number_of_seats desc;

---Q10:What is the total number of seats won by each party alliance (NDA, I.N.D.I.A, and OTHER) in each state for the India Elections 2024?
select pwr.alliance,
       s.state,
	   count(cwr.parliament_constituency) as number_of_seats
from constituencywise_results cwr
join statewise_results swr on cwr.parliament_constituency=swr.parliament_constituency
join partywise_results pwr on cwr.party_id=pwr.party_id
join states s on swr.state_id=s.state_id
group by pwr.alliance,s.state
order by number_of_seats desc;

--------------------Another method for summarized comparison-friendly version--------------------
select s.state,
       sum(case when pwr.alliance='NDA' then 1 else 0 end) as nda_seats,
	   sum(case when pwr.alliance='I.N.D.I.A' then 1 else 0 end) as india_seats,
	   sum(case when pwr.alliance='Others' then 1 else 0 end) as other_seats
from constituencywise_results cwr
join statewise_results swr on cwr.parliament_constituency=swr.parliament_constituency
join partywise_results pwr on cwr.party_id=pwr.party_id
join states s on swr.state_id=s.state_id
group by s.state;

---Q11:For each constituency within a given state in the 2024 elections,identify the winning candidate and the runner-up candidate.
with ranked as(
select row_number() over(partition by cwr.constituency_name order by cwd.total_votes desc) as rank,
       s.state,
       cwd.candidates,
	   cwd.party,
	   cwr.constituency_name
from constituencywise_details cwd 
join constituencywise_results cwr on cwd.constituency_id=cwr.constituency_id
join statewise_results swr on cwr.parliament_constituency=swr.parliament_constituency
join states s on swr.state_id=s.state_id)
select state,
       constituency_name as constituency,
	   max(case when rank=1 then candidates end) as winner,
	   max(case when rank=1 then party end) as winner_party,
	   max(case when rank=2 then candidates end) as runner_up,
	   max(case when rank=2 then party end) as runner_up_party
from ranked
group by state,constituency_name
order by state;

/*Q12:For the state of Maharashtra, find the total number of seats, total number of candidates, total 
 number of parties, total votes (including EVM and postal), and the breakdown of EVM and postal votes.*/
select count(distinct cwr.constituency_name) as total_seats,
       count(distinct cwd.candidates) as total_candidates,
	   count(distinct cwd.party) as total_parties,
	   sum(cwd.total_votes) as total_votes,
	   sum(cwd.evm_votes) as evm_votes ,
	   sum(cwd.postal_votes) as postal_votes
from constituencywise_details cwd
join constituencywise_results cwr on cwd.constituency_id=cwr.constituency_id
join statewise_results swr on cwr.parliament_constituency=swr.parliament_constituency
join states s on swr.state_id=s.state_id
where s.state='Maharashtra';

-- Q13: Compare EVM and Postal vote share percentage for each state.
SELECT 
    s.state,
    SUM(cwd.evm_votes) AS total_evm_votes,
    SUM(cwd.postal_votes) AS total_postal_votes,
    SUM(cwd.total_votes) AS total_votes,
    ROUND((SUM(cwd.evm_votes) * 100.0 / SUM(cwd.total_votes)), 2) AS evm_vote_percentage,
    ROUND((SUM(cwd.postal_votes) * 100.0 / SUM(cwd.total_votes)), 2) AS postal_vote_percentage
FROM constituencywise_details cwd
JOIN constituencywise_results cwr 
    ON cwd.constituency_id = cwr.constituency_id
JOIN statewise_results swr 
    ON cwr.parliament_constituency = swr.parliament_constituency
JOIN states s 
    ON swr.state_id = s.state_id
GROUP BY s.state
ORDER BY total_votes DESC;

----------------------------------------------------END OF THE PROJECT-------------------------------------------------------------

