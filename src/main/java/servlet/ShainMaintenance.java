package servlet;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import model.Shain;
import model.ShainDAO;

public class ShainMaintenance extends HttpServlet {

    private ShainDAO shainDAO = new ShainDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        switch (action==null?"list":action) {
            case "add":
                request.getRequestDispatcher("/WEB-INF/shain_touroku.jsp").forward(request, response);
                break;

            case "edit":
                int editId = Integer.parseInt(request.getParameter("id"));
                Shain editShain = shainDAO.findById(editId);
                request.setAttribute("shain", editShain);
                request.getRequestDispatcher("/WEB-INF/shain_edit.jsp").forward(request, response);
                break;

            case "delete":
                int deleteId = Integer.parseInt(request.getParameter("id"));
                Shain deleteShain = shainDAO.findById(deleteId);
                request.setAttribute("shain", deleteShain);
                request.getRequestDispatcher("/WEB-INF/shain_delete.jsp").forward(request, response);
                break;

            default:
                String userId = request.getParameter("userId");
                String name = request.getParameter("name");
                String gender = request.getParameter("gender");
                String sortField = request.getParameter("sortField");
                if (sortField == null || sortField.isEmpty()) sortField = "id";
                boolean asc = !"false".equals(request.getParameter("asc"));

                List<Shain> listShain = shainDAO.search(userId, name, gender, sortField, asc);

                request.setAttribute("shainList", listShain);
                request.getRequestDispatcher("/WEB-INF/shain_list.jsp").forward(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        if (action == null || action.isEmpty()) action = "list";

        String idStr, name, gender, note;
        Shain shain;

        switch (action) {
            case "add":
                name = request.getParameter("shimei");
                gender = request.getParameter("seibetsu");
                note = request.getParameter("bikou");

                if (name == null || name.isBlank() || gender == null || gender.isBlank()) {
                    request.setAttribute("shimeiError", "氏名と性別は必須です");
                    request.getRequestDispatcher("/WEB-INF/shain_touroku.jsp").forward(request, response);
                    return;
                }

                shain = new Shain();
                shain.setName(name);
                shain.setGender(gender);
                shain.setNote(note);
                shainDAO.insert(shain);

                response.sendRedirect(request.getContextPath() + "/maintenance?action=list");
                break;

            case "update":
                idStr = request.getParameter("id");
                name = request.getParameter("shimei");
                gender = request.getParameter("seibetsu");
                note = request.getParameter("bikou");

                if (idStr == null || idStr.isBlank() || name == null || name.isBlank() || gender == null || gender.isBlank()) {
                    request.setAttribute("shimeiError", "氏名と性別は必須です");
                    request.getRequestDispatcher("/WEB-INF/shain_edit.jsp").forward(request, response);
                    return;
                }

                shain = new Shain();
                shain.setId(Integer.parseInt(idStr));
                shain.setName(name);
                shain.setGender(gender);
                shain.setNote(note);
                shainDAO.update(shain);

                response.sendRedirect(request.getContextPath() + "/maintenance?action=list");
                break;

            case "delete":
                int deleteId = Integer.parseInt(request.getParameter("id"));
                shainDAO.delete(deleteId);
                response.sendRedirect(request.getContextPath() + "/maintenance?action=list");
                break;

            default:
                response.sendRedirect(request.getContextPath() + "/maintenance");
                break;
        }
    }
}
