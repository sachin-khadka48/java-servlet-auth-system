package com.learninglog.user.controller;



import com.learninglog.topic.Topic;
import com.learninglog.user.model.dao.userDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


import java.io.IOException;
import java.sql.Timestamp;
import java.util.List;

@WebServlet("/topic")
public class TopicServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String page= req.getParameter("page");

        if("list".equals(page)){
            try{
                List<Topic> topicList = userDao.fetchTopics();
                req.setAttribute("topics", topicList);
            }catch (Exception e){
                req.setAttribute("error","Something went wrong: " + e.getMessage());
            }
            req.getRequestDispatcher("pages/topic-list.jsp").forward(req,resp);
            return;
        }
        resp.sendRedirect(req.getContextPath() + "/topic?page=list");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String action = req.getParameter("action");
        if("add".equals(action)){
            int userId = Integer.parseInt(req.getParameter("user-id"));
            String  topicName = req.getParameter("topic-name");
            Timestamp createdAt = new Timestamp(System.currentTimeMillis());

            userDao dao = new userDao();
            try {
                boolean result = dao.insertTopic(topicName, userId, createdAt);
                if (!result) {
                    req.setAttribute("error", "Failed to add topic");
                }
            }catch (Exception e){
                req.setAttribute("error", "Something went wrong: " + e.getMessage());
            }
            resp.sendRedirect(req.getContextPath() + "/topic?page=list");
        } else if ("edit".equals(action)) {
            resp.sendRedirect(req.getContextPath() + "/topic?page=list");
        }
    }

}
