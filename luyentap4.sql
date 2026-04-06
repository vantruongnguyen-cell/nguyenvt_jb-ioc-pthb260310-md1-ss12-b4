create table orders(
	order_id serial primary key,
	product_id int references products(product_id),
	quantity int,
	total_amount numeric
);
alter table products add column price numeric;
update products set price = 1000 where product_id = 1; -- Laptop
update products set price = 100 where product_id = 2;  -- Mouse

create or replace function calculate_total_amount()
returns trigger AS $$
declare
    product_price numeric;
begin
    -- Lấy giá sản phẩm
    select price into product_price
    from products
    where product_id = new.product_id;

    -- Tính tổng tiền
    new.total_amount := product_price * new.quantity;

    return new;
end;
$$ language plpgsql;

create or replace trigger trg_auto_total_amount
before insert on orders
for each row
execute function auto_total_amount();

insert into orders(product_id, quantity)
values 
(1, 2),  -- Laptop
(2, 5);  -- Mouse
select * from orders;
