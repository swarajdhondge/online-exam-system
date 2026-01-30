<%--
    Document   : start_exam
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
                s=sf.openSession();
                // get exam details
                bean.Exam e=(bean.Exam)s.get(bean.Exam.class,examname);
                if(e!=null){
                    bean.Subject b=(bean.Subject)s.get(bean.Subject.class,e.getCcode());
                    // get all students for this branch
                    qr=s.createQuery("from bean.Student where branch='"+e.getBranch()+"'");
                    List students=qr.list();
                    ListIterator slit=students.listIterator();
                    int count=0;
                    while(slit.hasNext()){
                        bean.Student student=(bean.Student)slit.next();
                        GenerateQB qb=new GenerateQB();
                        ListIterator questions=qb.fetchSpecification(e.getSpecname(),s,qb);
                        qb.createXML(student.getRoll_no(),e,b,questions,student);
                        count++;
                    }
                    msg="Exam Started! Generated papers for "+count+" students.";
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
                <li class="active">Start Exam (All Students)</li>
            </ul>
            <div class="page-content-wrap">
                <div class="row">
                    <div class="col-md-8">
                        <div class="panel panel-default">
                            <div class="panel-heading">
                                <h3>Start Exam - All Students</h3>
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
