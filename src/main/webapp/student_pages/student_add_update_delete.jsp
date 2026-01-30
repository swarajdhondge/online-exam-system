<%--
    Document   : student_add_update_delete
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
                    bean.Student st=new bean.Student();
                    st.setRoll_no(request.getParameter("roll_no"));
                    st.setStudent_name(request.getParameter("student_name"));
                    st.setBranch(request.getParameter("branch"));
                    st.setYear(request.getParameter("year"));
                    st.setDob(request.getParameter("dob"));
                    s.save(st);
                    tr.commit();
                    msg="Student Added Successfully";
                }
                else if(action.equals("update")){
                    bean.Student st=(bean.Student)s.get(bean.Student.class,request.getParameter("roll_no"));
                    if(st!=null){
                        st.setStudent_name(request.getParameter("student_name"));
                        st.setBranch(request.getParameter("branch"));
                        st.setYear(request.getParameter("year"));
                        st.setDob(request.getParameter("dob"));
                        s.update(st);
                        tr.commit();
                        msg="Student Updated Successfully";
                    }else{
                        tr.rollback();
                        msg="Student Not Found";
                    }
                }
                else if(action.equals("delete")){
                    bean.Student st=(bean.Student)s.get(bean.Student.class,request.getParameter("roll_no"));
                    if(st!=null){
                        s.delete(st);
                        tr.commit();
                        msg="Student Deleted Successfully";
                    }else{
                        tr.rollback();
                        msg="Student Not Found";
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
                <li class="active">Add/Update/Delete Student</li>
            </ul>
            <div class="page-content-wrap">
                <div class="row">
                    <div class="col-md-8">
                        <div class="panel panel-default">
                            <div class="panel-heading">
                                <h3>Student Form</h3>
                            </div>
                            <div class="panel-body">
                                <%if(!msg.isEmpty()){%>
                                <div class="alert alert-info"><%=msg%></div>
                                <%}%>
                                <form method="post" class="form-horizontal">
                                    <div class="form-group">
                                        <label class="col-md-3 control-label">Roll No</label>
                                        <div class="col-md-6">
                                            <input type="text" class="form-control" name="roll_no" required/>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label class="col-md-3 control-label">Student Name</label>
                                        <div class="col-md-6">
                                            <input type="text" class="form-control" name="student_name" required/>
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
                                        <label class="col-md-3 control-label">Date of Birth</label>
                                        <div class="col-md-6">
                                            <input type="text" class="form-control" name="dob" placeholder="dd/MM/yyyy" required/>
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
                                <a href="student_display.jsp" class="btn btn-default">View Students</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

<%@include file="../includes/footer.jsp"%>
