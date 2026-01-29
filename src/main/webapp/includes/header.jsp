<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% String ctx=request.getContextPath(); %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <title>GPN Online Exam</title>
        <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <link rel="stylesheet" type="text/css" id="theme" href="<%=ctx%>/css/theme-default.css"/>
    </head>
    <body>
        <div class="page-container">
            <div class="page-sidebar">
                <ul class="x-navigation">
                    <li class="xn-logo">
                        <a href="<%=ctx%>/Dashboard.html">GPN Admin</a>
                        <a href="#" class="x-navigation-control"></a>
                    </li>
                    <li class="xn-profile">
                        <div class="profile">
                            <div class="profile-data">
                                <div class="profile-data-name">ADMIN</div>
                                <div class="profile-data-title">Online Examination System</div>
                            </div>
                        </div>
                    </li>
                    <li>
                        <a href="<%=ctx%>/Dashboard.html"><span class="fa fa-desktop"></span> <span class="xn-text">Dashboard</span></a>
                    </li>
                    <li class="xn-openable">
                        <a href="#"><span class="fa fa-users"></span> <span class="xn-text">Student</span></a>
                        <ul>
                            <li><a href="<%=ctx%>/student_pages/student_add_update_delete.jsp"><span class="fa fa-plus"></span> Add/Update/Delete</a></li>
                            <li><a href="<%=ctx%>/student_pages/student_display.jsp"><span class="fa fa-list"></span> View Students</a></li>
                            <li><a href="<%=ctx%>/student_pages/student_list_upload.jsp"><span class="fa fa-upload"></span> Upload (Excel)</a></li>
                        </ul>
                    </li>
                    <li class="xn-openable">
                        <a href="#"><span class="fa fa-book"></span> <span class="xn-text">Subject</span></a>
                        <ul>
                            <li><a href="<%=ctx%>/subject_pages/subject_add_update_delete.jsp"><span class="fa fa-plus"></span> Add/Update/Delete</a></li>
                            <li><a href="<%=ctx%>/subject_pages/subject_display.jsp"><span class="fa fa-list"></span> View Subjects</a></li>
                        </ul>
                    </li>
                    <li class="xn-openable">
                        <a href="#"><span class="fa fa-pencil-square-o"></span> <span class="xn-text">Exam</span></a>
                        <ul>
                            <li><a href="<%=ctx%>/exam_pages/add_exam.jsp"><span class="fa fa-plus"></span> Add Exam</a></li>
                            <li><a href="<%=ctx%>/exam_pages/add_specification.jsp"><span class="fa fa-cogs"></span> Add Specification</a></li>
                            <li><a href="<%=ctx%>/exam_pages/start_exam.jsp"><span class="fa fa-play"></span> Start Exam (All)</a></li>
                            <li><a href="<%=ctx%>/exam_pages/start_exam_single_student.jsp"><span class="fa fa-user"></span> Start Exam (Single)</a></li>
                            <li><a href="<%=ctx%>/exam_pages/end_exam.jsp"><span class="fa fa-stop"></span> End Exam</a></li>
                        </ul>
                    </li>
                    <li class="xn-openable">
                        <a href="#"><span class="fa fa-question-circle"></span> <span class="xn-text">Question Bank</span></a>
                        <ul>
                            <li><a href="<%=ctx%>/question_bank_pages/questionbank_add_update_delete.jsp"><span class="fa fa-plus"></span> Add/Update/Delete</a></li>
                            <li><a href="<%=ctx%>/question_bank_pages/questionbank_display.jsp"><span class="fa fa-list"></span> View Questions</a></li>
                            <li><a href="<%=ctx%>/question_bank_pages/questionbank_list_upload.jsp"><span class="fa fa-upload"></span> Upload (Excel)</a></li>
                        </ul>
                    </li>
                    <li class="xn-openable">
                        <a href="#"><span class="fa fa-bar-chart"></span> <span class="xn-text">Results</span></a>
                        <ul>
                            <li><a href="<%=ctx%>/result_pages/result_view.jsp"><span class="fa fa-table"></span> View Results</a></li>
                        </ul>
                    </li>
                    <li class="xn-openable">
                        <a href="#"><span class="fa fa-wifi"></span> <span class="xn-text">Connections</span></a>
                        <ul>
                            <li><a href="<%=ctx%>/connection_pages/connection.jsp"><span class="fa fa-plug"></span> View Connections</a></li>
                        </ul>
                    </li>
                    <li class="xn-openable">
                        <a href="#"><span class="fa fa-cogs"></span> <span class="xn-text">Admin</span></a>
                        <ul>
                            <li><a href="<%=ctx%>/admin_pages/admin_display.jsp"><span class="fa fa-user"></span> Admin Profile</a></li>
                        </ul>
                    </li>
                </ul>
            </div>
            <div class="page-content">
                <ul class="x-navigation x-navigation-horizontal x-navigation-panel">
                    <li class="xn-icon-button">
                        <a href="#" class="x-navigation-minimize"><span class="fa fa-dedent"></span></a>
                    </li>
                    <li class="xn-search">
                        <form role="form">
                            <input type="text" name="search" placeholder="Search..."/>
                        </form>
                    </li>
                    <li class="xn-icon-button pull-right">
                        <a href="#" class="mb-control" data-box="#mb-signout"><span class="fa fa-sign-out"></span></a>
                    </li>
                </ul>
