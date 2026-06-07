package com.lab6.servlet;

import java.io.IOException;
import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.TypedQuery;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.lab6.entity.Report;
import com.lab6.util.JpaUtil;

@WebServlet("/report")
public class ReportServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            TypedQuery<Report> query = em.createQuery(
                "SELECT new com.lab6.entity.Report(o.video.title, COUNT(o), MAX(o.likeDate), MIN(o.likeDate)) " +
                "FROM Favorite o GROUP BY o.video.title", Report.class);
            List<Report> reports = query.getResultList();
            req.setAttribute("reports", reports);
            req.getRequestDispatcher("/result-report.jsp").forward(req, resp);
        } finally {
            em.close();
        }
    }
}