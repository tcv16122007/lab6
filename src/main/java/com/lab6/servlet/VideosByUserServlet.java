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

@WebServlet("/videos-by-user")
public class VideosByUserServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String userId = req.getParameter("userId");
        EntityManager em = JpaUtil.getEntityManager();
        try {
            TypedQuery<Video> query = em.createQuery(
                "SELECT o.video FROM Favorite o WHERE o.user.id = :id", Video.class);
            query.setParameter("id", userId);
            List<Video> videos = query.getResultList();
            req.setAttribute("videos", videos);
            req.getRequestDispatcher("/result-videos.jsp").forward(req, resp);
        } finally {
            em.close();
        }
    }
}