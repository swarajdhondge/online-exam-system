<%--
    Document   : subject_display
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
                <li class="active">View Subjects</li>
            </ul>
            <div class="page-content-wrap">
                <div class="row">
                    <div class="col-md-12">
                        <div class="panel panel-default">
                            <div class="panel-heading">
                                <h3>Subject List</h3>
                            </div>
                            <div class="panel-body">
                                <div class="table-responsive">
                                    <table class="table table-bordered table-striped">
                                        <thead>
                                            <tr>
                                                <th>Course Code</th>
                                                <th>Course Name</th>
                                                <th>Branch</th>
                                                <th>Year</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <%
                                            try{
                                                s=sf.openSession();
                                                qr=s.createQuery("from bean.Subject");
                                                List li=qr.list();
                                                ListIterator lit=li.listIterator();
                                                while(lit.hasNext()){
                                                    bean.Subject sub=(bean.Subject)lit.next();
                                            %>
                                            <tr>
                                                <td><%=sub.getC_code()%></td>
                                                <td><%=sub.getC_name()%></td>
                                                <td><%=sub.getBranch()%></td>
                                                <td><%=sub.getYear()%></td>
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
                                <a href="subject_add_update_delete.jsp" class="btn btn-default">Add Subject</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

<%@include file="../includes/footer.jsp"%>
