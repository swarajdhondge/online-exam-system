<%--
    Document   : student_list_upload
    Author     : Swaraj
--%>

<%@include file="../includes/header.jsp"%>

            <ul class="breadcrumb">
                <li><a href="../Dashboard.html">Dashboard</a></li>
                <li class="active">Upload Student List (Excel)</li>
            </ul>
            <div class="page-content-wrap">
                <div class="row">
                    <div class="col-md-8">
                        <div class="panel panel-default">
                            <div class="panel-heading">
                                <h3>Upload Student Excel File</h3>
                            </div>
                            <div class="panel-body">
                                <%
                                String result=request.getParameter("result");
                                if(result!=null){
                                %>
                                <div class="alert alert-info"><%=result%></div>
                                <%}%>
                                <p>Upload an Excel (.xlsx) file with columns: Student Name, Roll No, Branch, Year, DOB</p>
                                <form method="post" action="student_file_upload.jsp" enctype="multipart/form-data">
                                    <div class="form-group">
                                        <label>Select Excel File</label>
                                        <input type="file" name="file" accept=".xlsx" required/>
                                    </div>
                                    <button type="submit" class="btn btn-success">Upload</button>
                                </form>
                                <br/>
                                <a href="../Dashboard.html" class="btn btn-default">Back to Dashboard</a>
                                <a href="student_display.jsp" class="btn btn-default">View Students</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

<%@include file="../includes/footer.jsp"%>
