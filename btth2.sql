--  Thủ tục tính tổng khách hàng
DELIMITER //
create procedure sp_count_customers_by_city( IN city_in varchar(100),
											OUT total_out int)
begin
	select count(customer) into totalCustomer from Customers where city = city_in;
end //
DELIMITER ;

CALL total_patients_by_heartRate('NYC', @total);


-- Khai báo biến nội bộ và gán giá trị 
DELIMITER //
create procedure sp_logic_test()
begin
		-- khai báo biến
        declare v_score  double;
        declare ranker varchar(25);
        -- thay đổi giá trị cho biến
        set v_score  = 8.5;
        -- Lập trình cấu trúc điều khiển IF-ELSE
        if v_score  < 5 then 
			set ranker = 'Yeu';
        elseif  v_score  < 8 then 
			set ranker = 'Kha';
        else 
			set ranker = 'Gioi';
        end if;
		select ranker;
end //
DELIMITER ;
call sp_logic_test();