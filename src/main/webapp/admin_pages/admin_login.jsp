<%--
    Document   : admin_login
    Author     : Swaraj
--%>

<%@page import="java.util.List"%>
<%@page import="Helping_Classes.Session_Factory"%>
<%@page import="org.hibernate.SessionFactory"%>
<%@page import="org.hibernate.Query"%>
<%@page import="org.hibernate.Session"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Admin Login Controller</title>
    </head>
    <body>
        <%!
        Session s;
        Query qr;
        SessionFactory sf;

        public void jspInit(){
        sf=Session_Factory.getSessionFactory();
        }
        %>
        <jsp:useBean id="al" scope="request" class="bean.Admin">
            <jsp:setProperty name="al" property="*" />
        </jsp:useBean>

        <%
        try{
            System.out.println("------Admin Login-----");
            s=sf.openSession();
            qr=s.createQuery("from bean.Admin where username='"+al.getUsername()+"' and password='"+al.getPassword()+"'");
            List li=qr.list();
            if(li.size()>0){
                System.out.println("------Login Success-----");
                session.setAttribute("admin",al.getUsername());
                response.sendRedirect("../Dashboard.html");
            }
            else{
                response.sendRedirect("../AdminLogin.html?result=Invalid Username or Password");
            }
        }
        catch(Exception e){
            e.printStackTrace();
            response.sendRedirect("../AdminLogin.html?result=Something went wrong");
        }
        finally{
        s.close();
        }
        %>
    </body>
</html>
