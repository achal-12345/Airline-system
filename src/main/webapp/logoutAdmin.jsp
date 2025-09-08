<%@ page session="false" %> <!-- Disable session -->
<%HttpSession session = request.getSession(false);
if (session != null) {
    session.invalidate();
}
response.sendRedirect("adminLogin.jsp");
%>
