<%--
    Document   : result_view
    Author     : Swaraj
--%>

<%@page import="java.util.List"%>
<%@page import="java.util.ListIterator"%>
<%@page import="Helping_Classes.Session_Factory"%>
<%@page import="Helping_Classes.getQ_no"%>
<%@page import="org.hibernate.SessionFactory"%>
<%@page import="org.hibernate.Query"%>
<%@page import="org.hibernate.Session"%>
<%@include file="../includes/header.jsp"%>

        <%!
        Session s;
        Query qr;
        SessionFactory sf;

        public void jspInit(){
        sf=Session_Factory.getSessionFactory();
        }
        %>

            <ul class="breadcrumb">
                <li><a href="../Dashboard.html">Dashboard</a></li>
                <li class="active">View Results</li>
            </ul>
            <div class="page-content-wrap">
                <div class="row">
                    <div class="col-md-4">
                        <div class="panel panel-default">
                            <div class="panel-heading">
                                <h3>Filter by Exam</h3>
                            </div>
                            <div class="panel-body">
                                <form method="get" class="form-horizontal">
                                    <div class="form-group">
                                        <label>Select Exam</label>
                                        <select class="form-control" name="examname">
                                            <option value="">-- All Exams --</option>
                                            <%
                                            try{
                                                ListIterator enames=getQ_no.getename();
                                                while(enames.hasNext()){
                                                    String en=(String)enames.next();
                                            %>
                                            <option value="<%=en%>"><%=en%></option>
                                            <%
                                                }
                                            }catch(Exception e){
                                                e.printStackTrace();
                                            }
                                            %>
                                        </select>
                                    </div>
                                    <button type="submit" class="btn btn-info">Filter</button>
                                </form>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-8">
                        <div class="panel panel-default">
                            <div class="panel-heading">
                                <h3>Exam Results</h3>
                            </div>
                            <div class="panel-body">
                                <div class="table-responsive">
                                    <table class="table table-bordered table-striped">
                                        <thead>
                                            <tr>
                                                <th>Roll No</th>
                                                <th>Student Name</th>
                                                <th>Exam Name</th>
                                                <th>Marks</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <%
                                            try{
                                                s=sf.openSession();
                                                String examFilter=request.getParameter("examname");
                                                if(examFilter!=null && !examFilter.isEmpty()){
                                                    qr=s.createQuery("from bean.ExamResult where exam_name='"+examFilter+"'");
                                                }else{
                                                    qr=s.createQuery("from bean.ExamResult");
                                                }
                                                List li=qr.list();
                                                ListIterator lit=li.listIterator();
                                                while(lit.hasNext()){
                                                    bean.ExamResult er=(bean.ExamResult)lit.next();
                                            %>
                                            <tr>
                                                <td><%=er.getRoll_no()%></td>
                                                <td><%=er.getStudent_name()%></td>
                                                <td><%=er.getExam_name()%></td>
                                                <td><%=er.getMarks()%></td>
                                            </tr>
                                            <%
                                                }
                                            }catch(Exception e){
                                                e.printStackTrace();
                                            }finally{
                                                s.close();
                                            }
                                            %>
                                        </tbody>
                                    </table>
                                </div>
                                <br/>
                                <a href="../Dashboard.html" class="btn btn-default">Back to Dashboard</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

<%@include file="../includes/footer.jsp"%>
