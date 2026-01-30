<%--
    Document   : admin_registration
    Author     : Swaraj
--%>

<%@page import="org.hibernate.Transaction"%>
<%@page import="Helping_Classes.Session_Factory"%>
<%@page import="org.hibernate.Session"%>
<%@page import="org.hibernate.SessionFactory"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ListIterator"%>
<%@page import="org.hibernate.Query"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Admin Registration Controller</title>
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
        <jsp:useBean id="ar" scope="request" class="bean.Admin">
            <jsp:setProperty name="ar" property="*" />
        </jsp:useBean>

        <%
        try{
            System.out.println("------Admin Registration-----");
            s=sf.openSession();
            qr=s.createQuery("select username from bean.Admin");
            boolean exists=false;
            List li=qr.list();
            ListIterator lit=li.listIterator();
            while(lit.hasNext()){
                String str=(String)lit.next();
                if(str.equals(ar.getUsername())){
                    exists=true;
                    System.out.println("------Username Exists-----");
                }
            }
            if(!exists){
                Transaction tr=s.beginTransaction();
                String pk=(String)s.save(ar);
                tr.commit();
                System.out.println("------Admin Registered-----"+pk);
                if(pk.equals(ar.getUsername())){
                    response.sendRedirect("../AdminLogin.html");
                }
                else{
                    response.sendRedirect("../AdminRegistration.html?result=Something went wrong");
                }
            }
            else{
                response.sendRedirect("../AdminRegistration.html?result=Username already exists");
            }
        }
        catch(Exception e){
            response.sendRedirect("../AdminRegistration.html?result=Something went wrong");
            e.printStackTrace();
        }
        finally{
        s.close();
        }
        %>
    </body>
</html>
