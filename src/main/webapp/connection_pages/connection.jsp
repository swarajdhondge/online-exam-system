<%--
    Document   : connection
    Author     : Swaraj
--%>

<%@page import="java.io.File"%>
<%@page import="java.util.List"%>
<%@page import="javax.naming.Context"%>
<%@page import="javax.naming.InitialContext"%>
<%@page import="org.jdom2.Document"%>
<%@page import="org.jdom2.Element"%>
<%@page import="org.jdom2.input.SAXBuilder"%>
<%@include file="../includes/header.jsp"%>

            <ul class="breadcrumb">
                <li><a href="../Dashboard.html">Dashboard</a></li>
                <li class="active">Student Connections</li>
            </ul>
            <div class="page-content-wrap">
                <div class="row">
                    <div class="col-md-8">
                        <div class="panel panel-default">
                            <div class="panel-heading">
                                <h3>Connected Students</h3>
                            </div>
                            <div class="panel-body">
                                <div class="table-responsive">
                                    <table class="table table-bordered table-striped">
                                        <thead>
                                            <tr>
                                                <th>Roll No</th>
                                                <th>IP Address</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <%
                                            try{
                                                Context env=(Context)new InitialContext().lookup("java:comp/env");
                                                String path=(String)env.lookup("root_dir");
                                                File file=new File(path+"Connection.xml");
                                                if(file.exists()){
                                                    SAXBuilder saxBuilder=new SAXBuilder();
                                                    Document document=saxBuilder.build(file);
                                                    Element rootNode=document.getRootElement();
                                                    List<Element> students=rootNode.getChildren("Student");
                                                    for(int i=0;i<students.size();i++){
                                                        Element student=students.get(i);
                                            %>
                                            <tr>
                                                <td><%=student.getAttributeValue("rollno")%></td>
                                                <td><%=student.getChildText("ip")%></td>
                                            </tr>
                                            <%
                                                    }
                                                }else{
                                            %>
                                            <tr><td colspan="2">No connection data found. Connection.xml does not exist.</td></tr>
                                            <%
                                                }
                                            }catch(Exception e){
                                                e.printStackTrace();
                                            %>
                                            <tr><td colspan="2">Error reading connection data: <%=e.getMessage()%></td></tr>
                                            <%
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
