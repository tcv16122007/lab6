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

import com.lab6.entity.Video;
import com.lab6.util.JpaUtil;

@WebServlet("/random10")
public class Random10Servlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            TypedQuery<Video> query = em.createNamedQuery("Report.random10", Video.class);
            List<Video> videos = query.getResultList();
            req.setAttribute("videos", videos);
            req.getRequestDispatcher("/result-videos.jsp").forward(req, resp);
        } finally {
            em.close();
        }
    }
}