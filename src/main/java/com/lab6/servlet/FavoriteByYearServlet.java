package com.lab6.servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.StoredProcedureQuery;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.lab6.entity.Report;
import com.lab6.util.JpaUtil;

@WebServlet("/favorite-by-year")
public class FavoriteByYearServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        int year = Integer.parseInt(req.getParameter("year"));
        EntityManager em = JpaUtil.getEntityManager();
        try {
            StoredProcedureQuery query = em.createStoredProcedureQuery("spFavoriteByYear");
            query.registerStoredProcedureParameter("Year", Integer.class, javax.persistence.ParameterMode.IN);
            query.setParameter("Year", year);
            
            @SuppressWarnings("unchecked")
            List<Object[]> results = query.getResultList();
            
            List<Report> reports = new ArrayList<>();
            for (Object[] row : results) {
                String groupName = (String) row[0];
                Long likes = ((Number) row[1]).longValue();
                Date newest = (Date) row[2];
                Date oldest = (Date) row[3];
                reports.add(new Report(groupName, likes, newest, oldest));
            }
            
            req.setAttribute("reports", reports);
            req.getRequestDispatcher("/result-report.jsp").forward(req, resp);
        } finally {
            em.close();
        }
    }
}