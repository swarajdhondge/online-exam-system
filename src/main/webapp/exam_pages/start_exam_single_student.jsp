<%--
    Document   : start_exam_single_student
    Author     : Swaraj
--%>

<%@page import="java.util.ListIterator"%>
<%@page import="java.util.List"%>
<%@page import="Helping_Classes.Session_Factory"%>
<%@page import="Helping_Classes.GenerateQB"%>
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
        if(action!=null && action.equals("start")){
            try{
                String examname=request.getParameter("examname");
                String roll_no=request.getParameter("roll_no");
                s=sf.openSession();
                bean.Exam e=(bean.Exam)s.get(bean.Exam.class,examname);
                bean.Student student=(bean.Student)s.get(bean.Student.class,roll_no);
                if(e!=null && student!=null){
                    bean.Subject b=(bean.Subject)s.get(bean.Subject.class,e.getCcode());
                    GenerateQB qb=new GenerateQB();
                    ListIterator questions=qb.fetchSpecification(e.getSpecname(),s,qb);
                    qb.createXML(student.getRoll_no(),e,b,questions,student);
                    msg="Exam paper generated for student: "+student.getStudent_name()+" ("+roll_no+")";
                }else{
                    msg="Exam or Student not found";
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
                <li class="active">Start Exam (Single Student)</li>
            </ul>
            <div class="page-content-wrap">
                <div class="row">
                    <div class="col-md-8">
                        <div class="panel panel-default">
                            <div class="panel-heading">
                                <h3>Start Exam - Single Student</h3>
                            </div>
                            <div class="panel-body">
                                <%if(!msg.isEmpty()){%>
                                <div class="alert alert-info"><%=msg%></div>
                                <%}%>
                                <form method="post" class="form-horizontal">
                                    <input type="hidden" name="action" value="start"/>
                                    <div class="form-group">
                                        <label class="col-md-3 control-label">Select Exam</label>
                                        <div class="col-md-6">
                                            <select class="form-control" name="examname" required>
                                                <option value="">-- Select Exam --</option>
                                                <%
                                                try{
                                                    s=sf.openSession();
                                                    qr=s.createQuery("from bean.Exam");
                                                    List exams=qr.list();
                                                    ListIterator elit=exams.listIterator();
                                                    while(elit.hasNext()){
                                                        bean.Exam ex=(bean.Exam)elit.next();
                                                %>
                                                <option value="<%=ex.getEname()%>"><%=ex.getEname()%> - <%=ex.getCname()%></option>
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
                                        <label class="col-md-3 control-label">Roll No</label>
                                        <div class="col-md-6">
                                            <input type="text" class="form-control" name="roll_no" required/>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <div class="col-md-6 col-md-offset-3">
                                            <button type="submit" class="btn btn-success">Start Exam</button>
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
