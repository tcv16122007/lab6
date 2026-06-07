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

@WebServlet("/videos-by-keyword")
public class VideosByKeywordServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String keyword = "%" + req.getParameter("keyword") + "%";
        EntityManager em = JpaUtil.getEntityManager();
        try {
            TypedQuery<Video> query = em.createQuery(
                "SELECT DISTINCT o.video FROM Favorite o WHERE o.video.title LIKE :keyword", Video.class);
            query.setParameter("keyword", keyword);
            List<Video> videos = query.getResultList();
            req.setAttribute("videos", videos);
            req.getRequestDispatcher("/result-videos.jsp").forward(req, resp);
        } finally {
            em.close();
        }
    }
}