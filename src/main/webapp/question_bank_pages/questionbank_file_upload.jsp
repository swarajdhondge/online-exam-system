<%--
    Document   : questionbank_file_upload
    Author     : Swaraj
--%>

<%@page import="java.io.File"%>
<%@page import="java.util.List"%>
<%@page import="org.apache.commons.fileupload.FileItem"%>
<%@page import="org.apache.commons.fileupload.disk.DiskFileItemFactory"%>
<%@page import="org.apache.commons.fileupload.servlet.ServletFileUpload"%>
<%@page import="Helping_Classes.questionbank_excel_upload"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Question Bank File Upload Controller</title>
    </head>
    <body>
        <%
        try{
            String uploadPath=System.getProperty("java.io.tmpdir");
            DiskFileItemFactory factory=new DiskFileItemFactory();
            factory.setRepository(new File(uploadPath));
            ServletFileUpload upload=new ServletFileUpload(factory);
            List<FileItem> items=upload.parseRequest(request);
            for(FileItem item:items){
                if(!item.isFormField()){
                    String fileName=item.getName();
                    String filePath=uploadPath+File.separator+fileName;
                    File uploadedFile=new File(filePath);
                    item.write(uploadedFile);
                    System.out.println("-----File Uploaded to: "+filePath+"-----");
                    new questionbank_excel_upload(filePath);
                    uploadedFile.delete();
                    response.sendRedirect("questionbank_list_upload.jsp?result=Questions Uploaded Successfully");
                }
            }
        }catch(Exception e){
            e.printStackTrace();
            response.sendRedirect("questionbank_list_upload.jsp?result=Upload Failed: "+e.getMessage());
        }
        %>
    </body>
</html>
