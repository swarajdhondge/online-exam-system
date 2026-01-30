<%--
    Document   : questionbank_list_upload
    Author     : Swaraj
--%>

<%@include file="../includes/header.jsp"%>

            <ul class="breadcrumb">
                <li><a href="../Dashboard.html">Dashboard</a></li>
                <li class="active">Upload Question Bank (Excel)</li>
            </ul>
            <div class="page-content-wrap">
                <div class="row">
                    <div class="col-md-8">
                        <div class="panel panel-default">
                            <div class="panel-heading">
                                <h3>Upload Question Bank Excel File</h3>
                            </div>
                            <div class="panel-body">
                                <%
                                String result=request.getParameter("result");
                                if(result!=null){
                                %>
                                <div class="alert alert-info"><%=result%></div>
                                <%}%>
                                <p>Upload an Excel (.xlsx) file with columns: Q.No, Course Name, Course Code, Question, Op1, Op2, Op3, Op4, Correct Answer, Unit No, Marks</p>
                                <form method="post" action="questionbank_file_upload.jsp" enctype="multipart/form-data">
                                    <div class="form-group">
                                        <label>Select Excel File</label>
                                        <input type="file" name="file" accept=".xlsx" required/>
                                    </div>
                                    <button type="submit" class="btn btn-success">Upload</button>
                                </form>
                                <br/>
                                <a href="../Dashboard.html" class="btn btn-default">Back to Dashboard</a>
                                <a href="questionbank_display.jsp" class="btn btn-default">View Questions</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

<%@include file="../includes/footer.jsp"%>
