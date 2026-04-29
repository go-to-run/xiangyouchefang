define(['jquery', 'bootstrap', 'backend', 'table', 'form'], function ($, undefined, Backend, Table, Form) {

    var Controller = {
        index: function () {
            // 初始化表格参数配置
            Table.api.init({
                extend: {
                    index_url: 'rent_car/index' + location.search,
                    add_url: 'rent_car/add',
                    edit_url: 'rent_car/edit',
                    del_url: 'rent_car/del',
                    multi_url: 'rent_car/multi',
                    import_url: 'rent_car/import',
                    table: 'rent_car',
                }
            });

            var table = $("#table");

            // 计价方式
            var typeMap = {0: '按月', 1: '按季度', 2: '按天', 3: '按小时'};
            // 交车方式
            var deliveryMap = {0: '指定地点交车', 1: '上门送车'};
            // 状态
            var statusMap = {0: '<span class="label label-default">下架</span>', 1: '<span class="label label-success">上架</span>'};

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
                        {field: 'car.image', title: __('Car.image'), operate: false, events: Table.api.events.image, formatter: Table.api.formatter.image},
                        {field: 'car.name', title: __('Car.name'), operate: 'LIKE', table: table, class: 'autocontent', formatter: Table.api.formatter.content},
                        {field: 'car.car_num', title: __('Car.car_num'), operate: 'LIKE'},
                        {field: 'user.nickname', title: __('User.nickname'), operate: 'LIKE'},
                        {field: 'service_provider.name', title: __('服务商'), operate: 'LIKE'},
                        {field: 'type', title: __('Type'), formatter: function (value) { return typeMap[value] || value; }},
                        {field: 'rent', title: __('Rent'), operate: 'BETWEEN'},
                        {field: 'deposit', title: __('Deposit'), operate: 'BETWEEN'},
                        {field: 'start_time', title: __('Start_time'), operate: 'RANGE', addclass: 'datetimerange', autocomplete: false, formatter: Table.api.formatter.datetime},
                        {field: 'end_time', title: __('End_time'), operate: 'RANGE', addclass: 'datetimerange', autocomplete: false, formatter: Table.api.formatter.datetime},
                        {field: 'delivery_method', title: __('Delivery_method'), formatter: function (value) { return deliveryMap[value] || value; }},
                        {field: 'status', title: __('Status'), formatter: function (value) { return statusMap[value] || value; }},
                        {field: 'create_time', title: __('Create_time'), operate: 'RANGE', addclass: 'datetimerange', autocomplete: false, formatter: Table.api.formatter.datetime},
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
