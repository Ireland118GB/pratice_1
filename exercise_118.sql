select user_id as id,
	   substr(user_username,1,8) as short_username,
	   to_char(trunc(user_lastlogin),'DD-MON-YYYY') as last_login
from users
where to_char(user_lastlogin,'MMYYYY') = '112023'
order by trunc(user_lastlogin) desc;


--show me users 

select u.user_username as user_name,
		 a.acc_id as account_id,
		 lower(r.reg_name) as region,
		 upper(at.type_name) as account_type
  from users u
 inner join accounts a
	 on u.user_id = a.user_id
 inner join regions r
	 on a.reg_id = r.reg_id
 inner join account_type at
	 on a.type_id = at.type_id
 order by u.user_username;


 -- workin with git 