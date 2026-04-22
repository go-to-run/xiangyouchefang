define(['jquery', 'bootstrap', 'backend', 'table', 'form'], function ($, undefined, Backend, Table, Form) {

    var Controller = {
        index: function () {
            // 初始化表格参数配置
            Table.api.init({
                extend: {
                    index_url: 'auth/admin/index',
                    add_url: 'auth/admin/add',
                    edit_url: 'auth/admin/edit',
                    del_url: 'auth/admin/del',
                    multi_url: 'auth/admin/multi',
                }
            });

            var table = $("#table");

            //在表格内容渲染完成后回调的事件
            table.on('post-body.bs.table', function (e, json) {
                $("tbody tr[data-index]", this).each(function () {
                    if (parseInt($("td:eq(1)", this).text()) == Config.admin.id) {
                        $("input[type=checkbox]", this).prop("disabled", true);
                    }
                });
            });

            // 初始化表格
            table.bootstrapTable({
                url: $.fn.bootstrapTable.defaults.extend.index_url,
                columns: [
                    [
                        {field: 'state', checkbox: true, },
                        {field: 'id', title: 'ID'},
                        {field: 'username', title: __('Username')},
                        {field: 'nickname', title: __('Nickname')},
                        {field: 'groups_text', title: __('Group'), operate:false, formatter: Table.api.formatter.label},
                        // {field: 'email', title: __('Email')},
                        {field: 'mobile', title: __('Mobile')},
                        {field: 'status', title: __("Status"), searchList: {"normal":__('Normal'),"hidden":__('Hidden')}, formatter: Table.api.formatter.status},
                        {field: 'logintime', title: __('Login time'), formatter: Table.api.formatter.datetime, operate: 'RANGE', addclass: 'datetimerange', sortable: true},
                        {field: 'operate', title: __('Operate'), table: table, events: Table.api.events.operate, formatter: function (value, row, index) {
                                if(row.id == Config.admin.id){
                                    return '';
                                }
                                return Table.api.formatter.operate.call(this, value, row, index);
                            }}
                    ]
                ]
            });

            // 为表格绑定事件
            Table.api.bindevent(table);
        },
        add: function () {
            $(document).on("change", "select[name='group[]']", function() { // 监控选择框的变化事件
                $(this).find("option:selected").each(function() {
                    if (($(this).val() * 1) === 6) {
                        // hasCarDealerService = true;
                        $("#c-user_id").removeClass("hide")
                    } else {
                        $("#c-user_id").addClass("hide")
                    }
                });
            });

            Form.api.bindevent($("form[role=form]"));
        },
        edit: function () {
            // 页面加载时检查user_id的值
            var userId = $("#c-user").val()
            // 根据user_id是否为0来显示或隐藏关联用户字段
            if (userId && parseInt(userId) !== 0) {
                $("#c-user_id").closest(".form-group").removeClass("hide");
            } else {
                $("#c-user_id").closest(".form-group").addClass("hide");
            }

            $(document).on("change", "select[name='group[]']", function() { // 监控选择框的变化事件
                var hasCarDealerService = false;
                $(this).find("option:selected").each(function() {
                    if (($(this).val() * 1) === 6) {
                        hasCarDealerService = true;
                    }
                });
                if (hasCarDealerService) {
                    $("#c-user_id").closest(".form-group").removeClass("hide")
                } else {
                    $("#c-user_id").closest(".form-group").addClass("hide").val(0);
                    // 切换组别时将user_id清空为0
                    // $("#c-user_id").val(0);
                }
            });

            Form.api.bindevent($("form[role=form]"));
        }
    };
    return Controller;
});
