<%--
    Document   : add_exam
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
                <li class="active">Add Exam</li>
            </ul>
            <div class="page-content-wrap">
                <div class="row">
                    <div class="col-md-8">
                        <div class="panel panel-default">
                            <div class="panel-heading">
                                <h3>Add New Exam</h3>
                            </div>
                            <div class="panel-body">
                                <%
                                String result=request.getParameter("result");
                                if(result!=null){
                                %>
                                <div class="alert alert-info"><%=result%></div>
                                <%}%>
                                <form method="post" action="../AddExam" class="form-horizontal">
                                    <div class="form-group">
                                        <label class="col-md-3 control-label">Exam Name</label>
                                        <div class="col-md-6">
                                            <input type="text" class="form-control" name="examname" required/>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label class="col-md-3 control-label">Course Code</label>
                                        <div class="col-md-6">
                                            <select class="form-control" name="ccode" required>
                                                <option value="">-- Select Course --</option>
                                                <%
                                                try{
                                                    s=sf.openSession();
                                                    qr=s.createQuery("from bean.Subject");
                                                    List li=qr.list();
                                                    ListIterator lit=li.listIterator();
                                                    while(lit.hasNext()){
                                                        bean.Subject sub=(bean.Subject)lit.next();
                                                %>
                                                <option value="<%=sub.getC_code()%>"><%=sub.getC_code()%> - <%=sub.getC_name()%></option>
                                                <%
                                                    }
                                                }catch(Exception e){
                                                    e.printStackTrace();
                                                }finally{
                                                    s.close();
                                                }
                                                %>
                                            </select>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label class="col-md-3 control-label">Specification</label>
                                        <div class="col-md-6">
                                            <select class="form-control" name="specname" required>
                                                <option value="">-- Select Specification --</option>
                                                <%
                                                try{
                                                    s=sf.openSession();
                                                    qr=s.createQuery("select distinct spec_name from bean.Specification");
                                                    List li2=qr.list();
                                                    ListIterator lit2=li2.listIterator();
                                                    while(lit2.hasNext()){
                                                        String spec=(String)lit2.next();
                                                %>
                                                <option value="<%=spec%>"><%=spec%></option>
                                                <%
                                                    }
                                                }catch(Exception e){
                                                    e.printStackTrace();
                                                }finally{
                                                    s.close();
                                                }
                                                %>
                                            </select>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label class="col-md-3 control-label">Exam Type</label>
                                        <div class="col-md-6">
                                            <select class="form-control" name="etype">
                                                <option value="PT">PT (Periodic Test)</option>
                                                <option value="Final">Final Exam</option>
                                            </select>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label class="col-md-3 control-label">Branch</label>
                                        <div class="col-md-6">
                                            <input type="text" class="form-control" name="branch" required/>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label class="col-md-3 control-label">Duration (minutes)</label>
                                        <div class="col-md-6">
                                            <input type="number" class="form-control" name="etime" required/>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <div class="col-md-6 col-md-offset-3">
                                            <button type="submit" class="btn btn-success">Add Exam</button>
                                        </div>
                                    </div>
                                </form>
                                <br/>
                                <a href="../Dashboard.html" class="btn btn-default">Back to Dashboard</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

<%@include file="../includes/footer.jsp"%>
