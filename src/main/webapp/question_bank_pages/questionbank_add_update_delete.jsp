<%--
    Document   : questionbank_add_update_delete
    Author     : Swaraj
--%>

<%@page import="org.hibernate.Transaction"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ListIterator"%>
<%@page import="Helping_Classes.Session_Factory"%>
<%@page import="Helping_Classes.getQ_no"%>
<%@page import="Helping_Classes.questionlist"%>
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
                if(action.equals("add")){
                    bean.Question_Bank qb=new bean.Question_Bank();
                    getQ_no gq=new getQ_no();
                    int nextQno=gq.qnumber();
                    qb.setQ_no(String.valueOf(nextQno));
                    qb.setC_code(request.getParameter("c_code"));
                    qb.setC_name(request.getParameter("c_name"));
                    qb.setQuestion(request.getParameter("question"));
                    qb.setOp1(request.getParameter("op1"));
                    qb.setOp2(request.getParameter("op2"));
                    qb.setOp3(request.getParameter("op3"));
                    qb.setOp4(request.getParameter("op4"));
                    qb.setC_ans(request.getParameter("c_ans"));
                    qb.setUnit_no(request.getParameter("unit_no"));
                    qb.setMarks(request.getParameter("marks"));
                    questionlist ql=new questionlist();
                    ql.saveque(qb,s);
                    msg="Question Added Successfully (Q.No: "+nextQno+")";
                }
                else if(action.equals("update")){
                    Transaction tr=s.beginTransaction();
                    bean.Question_Bank qb=(bean.Question_Bank)s.get(bean.Question_Bank.class,request.getParameter("q_no"));
                    if(qb!=null){
                        qb.setC_code(request.getParameter("c_code"));
                        qb.setC_name(request.getParameter("c_name"));
                        qb.setQuestion(request.getParameter("question"));
                        qb.setOp1(request.getParameter("op1"));
                        qb.setOp2(request.getParameter("op2"));
                        qb.setOp3(request.getParameter("op3"));
                        qb.setOp4(request.getParameter("op4"));
                        qb.setC_ans(request.getParameter("c_ans"));
                        qb.setUnit_no(request.getParameter("unit_no"));
                        qb.setMarks(request.getParameter("marks"));
                        s.update(qb);
                        tr.commit();
                        msg="Question Updated Successfully";
                    }else{
                        tr.rollback();
                        msg="Question Not Found";
                    }
                }
                else if(action.equals("delete")){
                    Transaction tr=s.beginTransaction();
                    bean.Question_Bank qb=(bean.Question_Bank)s.get(bean.Question_Bank.class,request.getParameter("q_no"));
                    if(qb!=null){
                        s.delete(qb);
                        tr.commit();
                        msg="Question Deleted Successfully";
                    }else{
                        tr.rollback();
                        msg="Question Not Found";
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
                <li class="active">Add/Update/Delete Question</li>
            </ul>
            <div class="page-content-wrap">
                <div class="row">
                    <div class="col-md-10">
                        <div class="panel panel-default">
                            <div class="panel-heading">
                                <h3>Question Bank Form</h3>
                            </div>
                            <div class="panel-body">
                                <%if(!msg.isEmpty()){%>
                                <div class="alert alert-info"><%=msg%></div>
                                <%}%>
                                <form method="post" class="form-horizontal">
                                    <div class="form-group">
                                        <label class="col-md-3 control-label">Q.No (for Update/Delete)</label>
                                        <div class="col-md-6">
                                            <input type="text" class="form-control" name="q_no" placeholder="Leave blank for Add"/>
                                        </div>
                                    </div>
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
                                        <label class="col-md-3 control-label">Question</label>
                                        <div class="col-md-6">
                                            <textarea class="form-control" name="question" rows="3" required></textarea>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label class="col-md-3 control-label">Option 1</label>
                                        <div class="col-md-6">
                                            <input type="text" class="form-control" name="op1" required/>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label class="col-md-3 control-label">Option 2</label>
                                        <div class="col-md-6">
                                            <input type="text" class="form-control" name="op2" required/>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label class="col-md-3 control-label">Option 3</label>
                                        <div class="col-md-6">
                                            <input type="text" class="form-control" name="op3" required/>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label class="col-md-3 control-label">Option 4</label>
                                        <div class="col-md-6">
                                            <input type="text" class="form-control" name="op4" required/>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label class="col-md-3 control-label">Correct Answer</label>
                                        <div class="col-md-6">
                                            <input type="text" class="form-control" name="c_ans" required placeholder="Enter the correct option text"/>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label class="col-md-3 control-label">Unit No</label>
                                        <div class="col-md-6">
                                            <input type="text" class="form-control" name="unit_no" required/>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label class="col-md-3 control-label">Marks</label>
                                        <div class="col-md-6">
                                            <select class="form-control" name="marks">
                                                <option value="1">1</option>
                                                <option value="2">2</option>
                                                <option value="4">4</option>
                                                <option value="8">8</option>
                                            </select>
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
                                <a href="questionbank_display.jsp" class="btn btn-default">View Questions</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

<%@include file="../includes/footer.jsp"%>
