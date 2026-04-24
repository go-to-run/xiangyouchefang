define(['jquery', 'bootstrap', 'backend', 'table', 'form'], function ($, undefined, Backend, Table, Form) {

    var Controller = {
        index: function () {
            // 初始化表格参数配置
            Table.api.init({
                extend: {
                    index_url: 'contract/index' + location.search,
                    add_url: 'contract/add',
                    edit_url: 'contract/edit',
                    del_url: 'contract/del',
                    multi_url: 'contract/multi',
                    import_url: 'contract/import',
                    table: 'contract',
                }
            });

            var table = $("#table");

            // 初始化表格
            table.bootstrapTable({
                url: $.fn.bootstrapTable.defaults.extend.index_url,
                pk: 'id',
                sortName: 'id',
                columns: [
                    [
                        {checkbox: true},
                        {field: 'id', title: __('Id')},
                        {field: 'user_id', title: __('User_id')},
                        {field: 'sn', title: __('Sn'), operate: 'LIKE', table: table, class: 'autocontent', formatter: Table.api.formatter.content},
                        {field: 'data', title: __('合同数据'), operate: 'LIKE', table: table, class: 'autocontent', formatter: function (value) {
                            return '<div>合同类型:'+ value.contract_type_text  +'</div></br>' +
                                '<div>合同名称:'+ value.contract_name  +'</div></br>' +
                                '<div>签约人:'+ value.partyB  +'</div></br>' +
                                '<div>联系方式:'+ value.mobile  +'</div></br>' +
                                '<div>店铺类型:'+ value.cate_name  +'</div></br>' +
                                '<div>地址:'+ value.address  +'</div></br>' +
                                '<div>合同期限:'+ value.deadline_start +'至'+ value.deadline_end  +'</div></br>' +
                                '<div>年限:'+ value.deadline +'年'  +'</div></br>'
                        }},
                        {field: 'signature_image', title: __('Signature_image'), operate: false, events: Table.api.events.image, formatter: Table.api.formatter.image},
                        {field: 'create_time', title: __('Create_time'), operate:'RANGE', addclass:'datetimerange', autocomplete:false, formatter: Table.api.formatter.datetime},
                        {field: 'user.nickname', title: __('User.nickname'), operate: 'LIKE'},
                        {field: 'user.avatar', title: __('User.avatar'), operate: 'LIKE', events: Table.api.events.image, formatter: Table.api.formatter.image},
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
