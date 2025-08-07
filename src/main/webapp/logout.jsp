<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
System.out.println("Logout page accessed."); // Debugging output
session.invalidate();
response.sendRedirect("login.jsp");
%>


