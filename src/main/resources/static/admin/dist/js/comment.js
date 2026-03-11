$(function () {
    $("#jqGrid").jqGrid({
        url: '/admin/comments/list',
        datatype: "json",
        colModel: [
            {label: 'id', name: 'commentId', index: 'commentId', width: 50, key: true, hidden: true},
            {label: '文章标题', name: 'blogTitle', index: 'blogTitle', width: 180},
            {label: '评论内容', name: 'commentBody', index: 'commentBody', width: 200},
            {label: '评论时间', name: 'commentCreateTime', index: 'commentCreateTime', width: 100},
            {label: '评论人名称', name: 'commentator', index: 'commentator', width: 80},
            {label: '评论人邮箱', name: 'email', index: 'email', width: 120},
            {label: '状态', name: 'commentStatus', index: 'commentStatus', width: 80, formatter: statusFormatter},
            {label: '回复内容', name: 'replyBody', index: 'replyBody', width: 150},
        ],
        height: 700,
        rowNum: 10,
        rowList: [10, 20, 50],
        styleUI: 'Bootstrap',
        loadtext: '信息读取中...',
        rownumbers: false,
        rownumWidth: 20,
        autowidth: false,
        width: null,
        shrinkToFit: false,
        multiselect: true,
        pager: "#jqGridPager",
        jsonReader: {
            root: "data.list",
            page: "data.currPage",
            total: "data.totalPage",
            records: "data.totalCount"
        },
        prmNames: {
            page: "page",
            rows: "limit",
            order: "order",
        },
        gridComplete: function () {
            //显示grid底部滚动条
            $("#jqGrid").closest(".ui-jqgrid-bdiv").css({"overflow-x": "auto"});
        }
    });
    $(window).resize(function () {
        $("#jqGrid").setGridWidth($(".card-body").width());
    });
    function statusFormatter(cellvalue) {
        if (cellvalue == 0) {
            return "<button type=\"button\" class=\"btn btn-block btn-secondary btn-sm\" style=\"width: 80%;\">待审核</button>";
        }
        else if (cellvalue == 1) {
            return "<button type=\"button\" class=\"btn btn-block btn-success btn-sm\" style=\"width: 80%;\">已审核</button>";
        }
    }

});

/**
 * 搜索功能
 */
function search() {
    //文章关键字
    var keyword = $('#keyword').val();
    //邮箱
    var email = $('#email').val();
    //开始日期
    var startDate = $('#startDate').val();
    //结束日期
    var endDate = $('#endDate').val();
    //状态
    var commentStatus = $('#commentStatus').val();
    
    //数据封装 - 空字符串不传递给后端
    var searchData = {};
    if (keyword && keyword.trim()) searchData.keyword = keyword.trim();
    if (email && email.trim()) searchData.email = email.trim();
    if (startDate) searchData.startDate = startDate;
    if (endDate) searchData.endDate = endDate;
    // 只有当状态不是空字符串时才传递（即选择了待审核或已审核）
    if (commentStatus === '0' || commentStatus === '1') {
        searchData.commentStatus = commentStatus;
    }
    
    //传入查询条件参数
    $("#jqGrid").jqGrid("setGridParam", {postData: searchData});
    //点击搜索按钮默认都从第一页开始
    $("#jqGrid").jqGrid("setGridParam", {page: 1});
    //提交post并刷新表格
    $("#jqGrid").jqGrid("setGridParam", {url: '/admin/comments/list'}).trigger("reloadGrid");
}

/**
 * 重置搜索
 */
function resetSearch() {
    $('#keyword').val('');
    $('#email').val('');
    $('#startDate').val('');
    $('#endDate').val('');
    $('#commentStatus').val('');
    // 获取并清除所有筛选参数
    var postData = $("#jqGrid").jqGrid("getGridParam", "postData");
    delete postData.keyword;
    delete postData.email;
    delete postData.startDate;
    delete postData.endDate;
    delete postData.commentStatus;
    $("#jqGrid").jqGrid("setGridParam", {postData: postData});
    $("#jqGrid").jqGrid("setGridParam", {page: 1});
    $("#jqGrid").jqGrid("setGridParam", {url: '/admin/comments/list'}).trigger("reloadGrid");
}

/**
 * jqGrid重新加载
 */
function reload() {
    var page = $("#jqGrid").jqGrid('getGridParam', 'page');
    $("#jqGrid").jqGrid('setGridParam', {
        page: page
    }).trigger("reloadGrid");
}

/**
 * 批量审核
 */
function checkDoneComments() {
    var ids = getSelectedRows();
    if (ids == null) {
        return;
    }
    swal({
        title: "确认弹框",
        text: "确认审核通过吗?",
        icon: "warning",
        buttons: true,
        dangerMode: true,
    }).then((flag) => {
            if (flag) {
                $.ajax({
                    type: "POST",
                    url: "/admin/comments/checkDone",
                    contentType: "application/json",
                    data: JSON.stringify(ids),
                    success: function (r) {
                        if (r.resultCode == 200) {
                            swal("审核成功", {
                                icon: "success",
                            });
                            $("#jqGrid").trigger("reloadGrid");
                        } else {
                            swal(r.message, {
                                icon: "error",
                            });
                        }
                    }
                });
            }
        }
    );
}

/**
 * 批量删除
 */
function deleteComments() {
    var ids = getSelectedRows();
    if (ids == null) {
        return;
    }
    swal({
        title: "确认弹框",
        text: "确认删除这些评论吗?",
        icon: "warning",
        buttons: true,
        dangerMode: true,
    }).then((flag) => {
            if (flag) {
                $.ajax({
                    type: "POST",
                    url: "/admin/comments/delete",
                    contentType: "application/json",
                    data: JSON.stringify(ids),
                    success: function (r) {
                        if (r.resultCode == 200) {
                            swal("删除成功", {
                                icon: "success",
                            });
                            $("#jqGrid").trigger("reloadGrid");
                        } else {
                            swal(r.message, {
                                icon: "error",
                            });
                        }
                    }
                });
            }
        }
    );
}


function reply() {
    var id = getSelectedRow();
    if (id == null) {
        return;
    }
    var rowData = $("#jqGrid").jqGrid('getRowData', id);
    console.log(rowData);
    if (rowData.commentStatus.indexOf('待审核') > -1) {
        swal("请先审核该评论再进行回复!", {
            icon: "warning",
        });
        return;
    }
    $("#replyBody").val('');
    $('#replyModal').modal('show');
}

//绑定modal上的保存按钮
$('#saveButton').click(function () {
    var replyBody = $("#replyBody").val();
    if (!validCN_ENString2_100(replyBody)) {
        swal("请输入符合规范的回复信息!", {
            icon: "warning",
        });
        return;
    } else {
        var url = '/admin/comments/reply';
        var id = getSelectedRow();
        var params = {"commentId": id, "replyBody": replyBody}
        $.ajax({
            type: 'POST',//方法类型
            url: url,
            data: params,
            success: function (result) {
                if (result.resultCode == 200) {
                    $('#replyModal').modal('hide');
                    swal("回复成功", {
                        icon: "success",
                    });
                    reload();
                }
                else {
                    $('#replyModal').modal('hide');
                    swal(result.message, {
                        icon: "error",
                    });
                }
                ;
            },
            error: function () {
                swal("操作失败", {
                    icon: "error",
                });
            }
        });
    }
});
