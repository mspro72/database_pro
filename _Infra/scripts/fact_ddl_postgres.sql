do $$
begin

    -- очистка для повторного запуска
    begin
        drop table if exists fact_purchases cascade;
        drop sequence if exists seq_fact_purchases cascade;
    end;


    -- таблица фактов закупки
    begin
        create sequence seq_fact_purchases;
        comment on sequence seq_fact_purchases is 'Счётчик кодов фактов закупки';

        create table fact_purchases
        (
            id bigint default nextval('public.seq_fact_purchases') not null,
            external_id bigint not null,
            product_id bigint not null,
            range_id bigint,
            category_id bigint not null,
            vendor_id bigint not null,
            quantity numeric(18,4) not null,
            amount numeric(18,2) not null,
            date_add timestamp default now(),
            time_id bigint not null
        );
        alter sequence seq_fact_purchases owned by fact_purchases.id;

        comment on table fact_purchases is 'Факт: закупка продукции (поступление на склад)';
        comment on column fact_purchases.id is 'Код факта закупки';
        comment on column fact_purchases.external_id is 'Код операции в исходной базе (MSSQL)';
        comment on column fact_purchases.product_id is 'Код номенклатуры (dim_product)';
        comment on column fact_purchases.range_id is 'Код единицы измерения (dim_ranges), может быть пустым';
        comment on column fact_purchases.category_id is 'Код группы номенклатуры (dim_category)';
        comment on column fact_purchases.vendor_id is 'Код поставщика (dim_vendors)';
        comment on column fact_purchases.quantity is 'Количество';
        comment on column fact_purchases.amount is 'Сумма';
        comment on column fact_purchases.date_add is 'Дата вставки записи';
        comment on column fact_purchases.time_id is 'Код временного отрезка, месяц закупки (dim_time)';
    end;


    -- ключи и связи с ресурсами
    begin
        alter table fact_purchases add constraint pk_fact_purchases primary key (id);
        comment on constraint pk_fact_purchases on fact_purchases is 'Первичный ключ';

        alter table fact_purchases add constraint uq_fact_purchases_external unique (external_id);
        comment on constraint uq_fact_purchases_external on fact_purchases is 'Одна операция источника только один раз';

        alter table fact_purchases add constraint fk_fact_purchases_product foreign key (product_id) references dim_product (id);
        comment on constraint fk_fact_purchases_product on fact_purchases is 'Связь с ресурсом номенклатуры';

        alter table fact_purchases add constraint fk_fact_purchases_range foreign key (range_id) references dim_ranges (id);
        comment on constraint fk_fact_purchases_range on fact_purchases is 'Связь с ресурсом единиц измерения';

        alter table fact_purchases add constraint fk_fact_purchases_category foreign key (category_id) references dim_category (id);
        comment on constraint fk_fact_purchases_category on fact_purchases is 'Связь с ресурсом групп номенклатуры';

        alter table fact_purchases add constraint fk_fact_purchases_vendor foreign key (vendor_id) references dim_vendors (id);
        comment on constraint fk_fact_purchases_vendor on fact_purchases is 'Связь с ресурсом поставщиков';

        alter table fact_purchases add constraint fk_fact_purchases_time foreign key (time_id) references dim_time (id);
        comment on constraint fk_fact_purchases_time on fact_purchases is 'Связь с ресурсом времени';
    end;

end $$;