								package servlet;

import java.io.IOException;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.User;

@WebFilter("/*")
public class AuthenticationFilter implements Filter {
    
    public void init(FilterConfig fConfig) throws ServletException {}
    
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) 
            throws IOException, ServletException {
        
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;
        
        String uri = req.getRequestURI();
        HttpSession session = req.getSession(false);
        
        User user = (session != null) ? (User) session.getAttribute("user") : null;
        
        if (uri.endsWith("login.jsp") || uri.endsWith("LoginServlet") || 
            uri.contains("/css/") || uri.contains("/js/") || uri.contains("/images/")) {
            chain.doFilter(request, response);
            return;
        }
        
        if (user == null) {
            res.sendRedirect("login.jsp");
            return;
        }
        
       
        
        chain.doFilter(request, response);
    }
    
    public void destroy() {}
}