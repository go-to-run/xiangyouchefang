define(['jquery', 'bootstrap', 'backend', 'table', 'form'], function ($, undefined, Backend, Table, Form) {

    var Controller = {
        index: function () {
            // 初始化表格参数配置
            Table.api.init({
                extend: {
                    index_url: 'car_owner_certification/index' + location.search,
                    // add_url: 'car_owner_certification/add',
                    // edit_url: 'car_owner_certification/edit',
                    del_url: 'car_owner_certification/del',
                    multi_url: 'car_owner_certification/multi',
                    import_url: 'car_owner_certification/import',
                    table: 'car_owner_certification',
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
                        {field: 'name', title: __('Name'), operate: 'LIKE', table: table, class: 'autocontent', formatter: Table.api.formatter.content},
                        {field: 'gender', title: __('Gender'), searchList: {0: __('未知'), 1: __('男'), 2: __('女')}, formatter: Table.api.formatter.status},
                        {field: 'mobile', title: __('Mobile'), operate: 'LIKE', table: table, class: 'autocontent', formatter: Table.api.formatter.content},
                        {field: 'id_card_number', title: __('Id_card_number'), operate: 'LIKE', table: table, class: 'autocontent', formatter: Table.api.formatter.content},
                        {field: 'validity_period_time', title: __('Validity_period_time'), operate:'RANGE', addclass:'datetimerange', autocomplete:false, formatter: Table.api.formatter.datetime},
                        {field: 'id_card_positive', title: __('Id_card_positive'), operate: false, table: table, class: 'autocontent', formatter: Table.api.formatter.image},
                        {field: 'id_card_back_side', title: __('Id_card_back_side'), operate: false, table: table, class: 'autocontent', formatter: Table.api.formatter.image},
                        {field: 'vehicle_license', title: __('Vehicle_license'), operate: 'LIKE', table: table, class: 'autocontent', formatter: Table.api.formatter.image},
                        {field: 'status_text', title: __('Status')},
                        {field: 'reason_rejection', title: __('Reason_rejection'), operate: 'LIKE', table: table, class: 'autocontent', formatter: Table.api.formatter.content},
                        {field: 'create_time', title: __('Create_time'), operate:'RANGE', addclass:'datetimerange', autocomplete:false, formatter: Table.api.formatter.datetime},
                        {field: 'operate', title: __('Operate'), table: table, events: Table.api.events.operate, formatter: Table.api.formatter.operate, buttons: [
                                {
                                    name: 'audit',
                                    text: '审核',
                                    title: '审核',
                                    classname: 'btn btn-xs btn-primary btn-dialog',
                                    icon: 'fa fa-list',
                                    url: 'car_owner_certification/audit',
                                    callback: function (data) {
                                        Layer.alert("接收到回传数据：" + JSON.stringify(data), {title: "回传数据"});
                                    },
                                    visible: function (row) {
                                        // 只有状态为0（待审核）的记录显示审核按钮
                                        return row.status == 0;
                                    },
                                },
                        ]}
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
        audit: function () {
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
