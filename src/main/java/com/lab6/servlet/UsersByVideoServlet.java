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

import com.lab6.entity.User;
import com.lab6.util.JpaUtil;

@WebServlet("/users-by-video")
public class UsersByVideoServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String videoId = req.getParameter("videoId");
        EntityManager em = JpaUtil.getEntityManager();
        try {
            TypedQuery<User> query = em.createQuery(
                "SELECT o.user FROM Favorite o WHERE o.video.id = :videoId", User.class);
            query.setParameter("videoId", videoId);
            List<User> users = query.getResultList();
            req.setAttribute("users", users);
            req.getRequestDispatcher("/result-users.jsp").forward(req, resp);
        } finally {
            em.close();
        }
    }
}