define(['jquery', 'bootstrap', 'backend', 'table', 'form'], function ($, undefined, Backend, Table, Form) {

    var Controller = {
        index: function () {
            // 初始化表格参数配置
            Table.api.init({
                extend: {
                    index_url: 'user_car/index' + location.search,
                    add_url: 'user_car/add',
                    edit_url: 'user_car/edit',
                    del_url: 'user_car/del',
                    multi_url: 'user_car/multi',
                    import_url: 'user_car/import',
                    table: 'user_car',
                }
            });

            var table = $("#table");

            // 初始化表格
            table.bootstrapTable({
                url: $.fn.bootstrapTable.defaults.extend.index_url,
                pk: 'id',
                sortName: 'id',
                fixedColumns: true,
                fixedRightNumber: 1,
                columns: [
                    [
                        {checkbox: true},
                        {field: 'id', title: __('Id')},
                        {field: 'image', title: __('Image'), operate: false, events: Table.api.events.image, formatter: Table.api.formatter.image},
                        {field: 'name', title: __('Name'), operate: 'LIKE', table: table, class: 'autocontent', formatter: Table.api.formatter.content},
                        {field: 'car_num', title: __('Car_num'), operate: 'LIKE'},
                        {field: 'type', title: __('Type'), operate: 'LIKE', table: table, class: 'autocontent', formatter: Table.api.formatter.content},
                        {field: 'seating_capacity', title: __('Seating_capacity')},
                        {field: 'car_type', title: __('Car_type')},
                        {field: 'vl_validity_period', title: __('Vl_validity_period')},
                        {field: 'insurance_validity_period', title: __('Insurance_validity_period')},
                        {field: 'vl_image', title: __('Vl_image'), operate: false, events: Table.api.events.image, formatter: Table.api.formatter.image},
                        {field: 'insurance_policy_images', title: __('Insurance_policy_images'), operate: false, events: Table.api.events.image, formatter: Table.api.formatter.images},
                        {field: 'user.nickname', title: __('User.nickname'), operate: 'LIKE'},
                        {field: 'operate', title: __('Operate'), table: table, events: Table.api.events.operate, formatter: Table.api.formatter.operate}
                    ]
                ]
            });

            // 为表格绑定事件
            Table.api.bindevent(table);
        },
        add: function () {
            Controller.api.bindevent();
        },
        edit: function () {
            Controller.api.bindevent();
        },
        api: {
            bindevent: function () {
                Form.api.bindevent($("form[role=form]"));
            }
        }
    };
    return Controller;
});
