<%--
    Document   : questionbank_display
    Author     : Swaraj
--%>

<%@page import="java.util.List"%>
<%@page import="java.util.ListIterator"%>
<%@page import="Helping_Classes.Session_Factory"%>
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
                <li class="active">View Question Bank</li>
            </ul>
            <div class="page-content-wrap">
                <div class="row">
                    <div class="col-md-12">
                        <div class="panel panel-default">
                            <div class="panel-heading">
                                <h3>Question Bank</h3>
                            </div>
                            <div class="panel-body">
                                <div class="table-responsive">
                                    <table class="table table-bordered table-striped">
                                        <thead>
                                            <tr>
                                                <th>Q.No</th>
                                                <th>Course</th>
                                                <th>Question</th>
                                                <th>Op1</th>
                                                <th>Op2</th>
                                                <th>Op3</th>
                                                <th>Op4</th>
                                                <th>Answer</th>
                                                <th>Unit</th>
                                                <th>Marks</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <%
                                            try{
                                                s=sf.openSession();
                                                qr=s.createQuery("from bean.Question_Bank");
                                                List li=qr.list();
                                                ListIterator lit=li.listIterator();
                                                while(lit.hasNext()){
                                                    bean.Question_Bank qb=(bean.Question_Bank)lit.next();
                                            %>
                                            <tr>
                                                <td><%=qb.getQ_no()%></td>
                                                <td><%=qb.getC_code()%> - <%=qb.getC_name()%></td>
                                                <td><%=qb.getQuestion()%></td>
                                                <td><%=qb.getOp1()%></td>
                                                <td><%=qb.getOp2()%></td>
                                                <td><%=qb.getOp3()%></td>
                                                <td><%=qb.getOp4()%></td>
                                                <td><%=qb.getC_ans()%></td>
                                                <td><%=qb.getUnit_no()%></td>
                                                <td><%=qb.getMarks()%></td>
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
                                <a href="questionbank_add_update_delete.jsp" class="btn btn-default">Add Question</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

<%@include file="../includes/footer.jsp"%>
