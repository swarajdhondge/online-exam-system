<%--
    Document   : add_specification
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
        if(action!=null && action.equals("add")){
            try{
                s=sf.openSession();
                // get next spec_id
                qr=s.createQuery("select max(spec_id) from bean.Specification");
                List li=qr.list();
                int nextId=1;
                if(li.get(0)!=null){
                    nextId=((Integer)li.get(0))+1;
                }
                Transaction tr=s.beginTransaction();
                bean.Specification spec=new bean.Specification();
                spec.setSpec_id(nextId);
                spec.setSpec_name(request.getParameter("spec_name"));
                spec.setC_code(request.getParameter("c_code"));
                spec.setUnit_no(request.getParameter("unit_no"));
                spec.setBranch(request.getParameter("branch"));
                spec.setMk1(request.getParameter("mk1"));
                spec.setMk2(request.getParameter("mk2"));
                spec.setMk4(request.getParameter("mk4"));
                spec.setMk8(request.getParameter("mk8"));
                int total=Integer.parseInt(request.getParameter("mk1"))*1
                         +Integer.parseInt(request.getParameter("mk2"))*2
                         +Integer.parseInt(request.getParameter("mk4"))*4
                         +Integer.parseInt(request.getParameter("mk8"))*8;
                spec.setTotal(String.valueOf(total));
                s.save(spec);
                tr.commit();
                msg="Specification Added Successfully (Total Marks: "+total+")";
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
                <li class="active">Add Specification</li>
            </ul>
            <div class="page-content-wrap">
                <div class="row">
                    <div class="col-md-8">
                        <div class="panel panel-default">
                            <div class="panel-heading">
                                <h3>Add Exam Specification</h3>
                            </div>
                            <div class="panel-body">
                                <%if(!msg.isEmpty()){%>
                                <div class="alert alert-info"><%=msg%></div>
                                <%}%>
                                <form method="post" class="form-horizontal">
                                    <input type="hidden" name="action" value="add"/>
                                    <div class="form-group">
                                        <label class="col-md-3 control-label">Specification Name</label>
                                        <div class="col-md-6">
                                            <input type="text" class="form-control" name="spec_name" required/>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label class="col-md-3 control-label">Course Code</label>
                                        <div class="col-md-6">
                                            <select class="form-control" name="c_code" required>
                                                <option value="">-- Select Course --</option>
                                                <%
                                                try{
                                                    s=sf.openSession();
                                                    qr=s.createQuery("from bean.Subject");
                                                    List sli=qr.list();
                                                    ListIterator slit=sli.listIterator();
                                                    while(slit.hasNext()){
                                                        bean.Subject sub=(bean.Subject)slit.next();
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
                                        <label class="col-md-3 control-label">Unit No</label>
                                        <div class="col-md-6">
                                            <input type="text" class="form-control" name="unit_no" required/>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label class="col-md-3 control-label">Branch</label>
                                        <div class="col-md-6">
                                            <input type="text" class="form-control" name="branch" required/>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label class="col-md-3 control-label">1-Mark Questions</label>
                                        <div class="col-md-6">
                                            <input type="number" class="form-control" name="mk1" value="0" required/>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label class="col-md-3 control-label">2-Mark Questions</label>
                                        <div class="col-md-6">
                                            <input type="number" class="form-control" name="mk2" value="0" required/>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label class="col-md-3 control-label">4-Mark Questions</label>
                                        <div class="col-md-6">
                                            <input type="number" class="form-control" name="mk4" value="0" required/>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label class="col-md-3 control-label">8-Mark Questions</label>
                                        <div class="col-md-6">
                                            <input type="number" class="form-control" name="mk8" value="0" required/>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <div class="col-md-6 col-md-offset-3">
                                            <button type="submit" class="btn btn-success">Add Specification</button>
                                        </div>
                                    </div>
                                </form>

                                <hr/>
                                <h4>Existing Specifications</h4>
                                <div class="table-responsive">
                                    <table class="table table-bordered table-striped">
                                        <thead>
                                            <tr>
                                                <th>ID</th>
                                                <th>Spec Name</th>
                                                <th>Course Code</th>
                                                <th>Unit</th>
                                                <th>Branch</th>
                                                <th>1-Mk</th>
                                                <th>2-Mk</th>
                                                <th>4-Mk</th>
                                                <th>8-Mk</th>
                                                <th>Total</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <%
                                            try{
                                                s=sf.openSession();
                                                qr=s.createQuery("from bean.Specification");
                                                List specli=qr.list();
                                                ListIterator speclit=specli.listIterator();
                                                while(speclit.hasNext()){
                                                    bean.Specification sp=(bean.Specification)speclit.next();
                                            %>
                                            <tr>
                                                <td><%=sp.getSpec_id()%></td>
                                                <td><%=sp.getSpec_name()%></td>
                                                <td><%=sp.getC_code()%></td>
                                                <td><%=sp.getUnit_no()%></td>
                                                <td><%=sp.getBranch()%></td>
                                                <td><%=sp.getMk1()%></td>
                                                <td><%=sp.getMk2()%></td>
                                                <td><%=sp.getMk4()%></td>
                                                <td><%=sp.getMk8()%></td>
                                                <td><%=sp.getTotal()%></td>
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
                            </div>
                        </div>
                    </div>
                </div>
            </div>

<%@include file="../includes/footer.jsp"%>
