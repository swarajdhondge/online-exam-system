<%--
    Document   : admin_display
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
                <li class="active">Admin Profile</li>
            </ul>
            <div class="page-content-wrap">
                <div class="row">
                    <div class="col-md-12">
                        <div class="panel panel-default">
                            <div class="panel-heading">
                                <h3>Admin Accounts</h3>
                            </div>
                            <div class="panel-body">
                                <table class="table table-bordered table-striped">
                                    <thead>
                                        <tr>
                                            <th>Username</th>
                                            <th>Email</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <%
                                        try{
                                            s=sf.openSession();
                                            qr=s.createQuery("from bean.Admin");
                                            List li=qr.list();
                                            ListIterator lit=li.listIterator();
                                            while(lit.hasNext()){
                                                bean.Admin a=(bean.Admin)lit.next();
                                        %>
                                        <tr>
                                            <td><%=a.getUsername()%></td>
                                            <td><%=a.getEmail()%></td>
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
                                <br/>
                                <a href="../Dashboard.html" class="btn btn-default">Back to Dashboard</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

<%@include file="../includes/footer.jsp"%>
