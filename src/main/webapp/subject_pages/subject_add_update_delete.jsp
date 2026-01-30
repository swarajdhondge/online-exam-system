<%--
    Document   : subject_add_update_delete
    Author     : Swaraj
--%>

<%@page import="org.hibernate.Transaction"%>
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

        <%
        String msg="";
        String action=request.getParameter("action");
        if(action!=null){
            try{
                s=sf.openSession();
                Transaction tr=s.beginTransaction();
                if(action.equals("add")){
                    bean.Subject sub=new bean.Subject();
                    sub.setC_code(request.getParameter("c_code"));
                    sub.setC_name(request.getParameter("c_name"));
                    sub.setBranch(request.getParameter("branch"));
                    sub.setYear(request.getParameter("year"));
                    s.save(sub);
                    tr.commit();
                    msg="Subject Added Successfully";
                }
                else if(action.equals("update")){
                    bean.Subject sub=(bean.Subject)s.get(bean.Subject.class,request.getParameter("c_code"));
                    if(sub!=null){
                        sub.setC_name(request.getParameter("c_name"));
                        sub.setBranch(request.getParameter("branch"));
                        sub.setYear(request.getParameter("year"));
                        s.update(sub);
                        tr.commit();
                        msg="Subject Updated Successfully";
                    }else{
                        tr.rollback();
                        msg="Subject Not Found";
                    }
                }
                else if(action.equals("delete")){
                    bean.Subject sub=(bean.Subject)s.get(bean.Subject.class,request.getParameter("c_code"));
                    if(sub!=null){
                        s.delete(sub);
                        tr.commit();
                        msg="Subject Deleted Successfully";
                    }else{
                        tr.rollback();
                        msg="Subject Not Found";
                    }
                }
            }catch(Exception e){
                msg="Error: "+e.getMessage();
                e.printStackTrace();
            }finally{
                s.close();
            }
        }
        %>

            <ul class="breadcrumb">
                <li><a href="../Dashboard.html">Dashboard</a></li>
                <li class="active">Add/Update/Delete Subject</li>
            </ul>
            <div class="page-content-wrap">
                <div class="row">
                    <div class="col-md-8">
                        <div class="panel panel-default">
                            <div class="panel-heading">
                                <h3>Subject Form</h3>
                            </div>
                            <div class="panel-body">
                                <%if(!msg.isEmpty()){%>
                                <div class="alert alert-info"><%=msg%></div>
                                <%}%>
                                <form method="post" class="form-horizontal">
                                    <div class="form-group">
                                        <label class="col-md-3 control-label">Course Code</label>
                                        <div class="col-md-6">
                                            <input type="text" class="form-control" name="c_code" required/>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label class="col-md-3 control-label">Course Name</label>
                                        <div class="col-md-6">
                                            <input type="text" class="form-control" name="c_name" required/>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label class="col-md-3 control-label">Branch</label>
                                        <div class="col-md-6">
                                            <input type="text" class="form-control" name="branch" required/>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label class="col-md-3 control-label">Year</label>
                                        <div class="col-md-6">
                                            <input type="text" class="form-control" name="year" required/>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <div class="col-md-6 col-md-offset-3">
                                            <button type="submit" name="action" value="add" class="btn btn-success">Add</button>
                                            <button type="submit" name="action" value="update" class="btn btn-info">Update</button>
                                            <button type="submit" name="action" value="delete" class="btn btn-danger">Delete</button>
                                        </div>
                                    </div>
                                </form>
                                <br/>
                                <a href="../Dashboard.html" class="btn btn-default">Back to Dashboard</a>
                                <a href="subject_display.jsp" class="btn btn-default">View Subjects</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

<%@include file="../includes/footer.jsp"%>
