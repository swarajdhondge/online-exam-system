<%--
    Document   : end_exam
    Author     : Swaraj
--%>

<%@page import="java.util.ListIterator"%>
<%@page import="java.util.List"%>
<%@page import="Helping_Classes.Session_Factory"%>
<%@page import="Helping_Classes.exam_result"%>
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
        if(action!=null && action.equals("end")){
            try{
                String examname=request.getParameter("examname");
                s=sf.openSession();
                bean.Exam e=(bean.Exam)s.get(bean.Exam.class,examname);
                if(e!=null){
                    // get all students for this branch
                    qr=s.createQuery("from bean.Student where branch='"+e.getBranch()+"'");
                    List students=qr.list();
                    ListIterator slit=students.listIterator();
                    exam_result er=new exam_result();
                    int count=0;
                    while(slit.hasNext()){
                        bean.Student student=(bean.Student)slit.next();
                        er.studentMarks(student.getRoll_no(),s,e);
                        er.exam_question_bank(student.getRoll_no(),e,sf);
                        count++;
                    }
                    msg="Exam ended! Results saved for "+count+" students.";
                }else{
                    msg="Exam not found";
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
                <li class="active">End Exam</li>
            </ul>
            <div class="page-content-wrap">
                <div class="row">
                    <div class="col-md-8">
                        <div class="panel panel-default">
                            <div class="panel-heading">
                                <h3>End Exam &amp; Save Results</h3>
                            </div>
                            <div class="panel-body">
                                <%if(!msg.isEmpty()){%>
                                <div class="alert alert-info"><%=msg%></div>
                                <%}%>
                                <form method="post" class="form-horizontal">
                                    <input type="hidden" name="action" value="end"/>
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
                                                <option value="<%=ex.getEname()%>"><%=ex.getEname()%> - <%=ex.getCname()%> (<%=ex.getBranch()%>)</option>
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
                                        <div class="col-md-6 col-md-offset-3">
                                            <button type="submit" class="btn btn-danger">End Exam &amp; Save Results</button>
                                        </div>
                                    </div>
                                </form>
                                <br/>
                                <a href="../Dashboard.html" class="btn btn-default">Back to Dashboard</a>
                                <a href="../result_pages/result_view.jsp" class="btn btn-default">View Results</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

<%@include file="../includes/footer.jsp"%>
