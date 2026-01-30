<%--
    Document   : student_display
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
                <li class="active">View Students</li>
            </ul>
            <div class="page-content-wrap">
                <div class="row">
                    <div class="col-md-12">
                        <div class="panel panel-default">
                            <div class="panel-heading">
                                <h3>Student List</h3>
                            </div>
                            <div class="panel-body">
                                <div class="table-responsive">
                                    <table class="table table-bordered table-striped">
                                        <thead>
                                            <tr>
                                                <th>Roll No</th>
                                                <th>Student Name</th>
                                                <th>Branch</th>
                                                <th>Year</th>
                                                <th>DOB</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <%
                                            try{
                                                s=sf.openSession();
                                                qr=s.createQuery("from bean.Student");
                                                List li=qr.list();
                                                ListIterator lit=li.listIterator();
                                                while(lit.hasNext()){
                                                    bean.Student st=(bean.Student)lit.next();
                                            %>
                                            <tr>
                                                <td><%=st.getRoll_no()%></td>
                                                <td><%=st.getStudent_name()%></td>
                                                <td><%=st.getBranch()%></td>
                                                <td><%=st.getYear()%></td>
                                                <td><%=st.getDob()%></td>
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
                                <a href="student_add_update_delete.jsp" class="btn btn-default">Add Student</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

<%@include file="../includes/footer.jsp"%>
