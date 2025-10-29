package com.ctrl;

import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.AdminDAO;
import com.dao.MaintenanceDAO;
import com.dao.ProductDAO;
import com.dao.UserDAO;
import com.pojo.Maintenance;
import com.pojo.Product;
import com.pojo.User;

/**
 * Servlet implementation class ProductServlet
 */
@WebServlet("/")
public class ProductServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private ProductDAO productDAO;
	private UserDAO userDAO;
	private MaintenanceDAO mdao;
	private AdminDAO adminDAO;

	public void init() throws ServletException {
		productDAO = new ProductDAO();
		userDAO = new UserDAO();
		mdao = new MaintenanceDAO();
		adminDAO = new AdminDAO();
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		String action = request.getServletPath();

		switch (action) {
		case "/MaintenanaceDone":
			maintenanceSuccess(request, response);
			break;
		case "/selectformaintenance":
			selectedByAdminForMaintainanace(request, response);
			break;
		case "/insert":
			insertProduct(request, response);
			break;
		case "/new":
			showForm(request, response);
			break;
		case "/delete":
			try {
				deleteProduct(request, response);
			} catch (SQLException | IOException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			break;
		case "/list":
			listProduct(request, response);
			break;
		case "/searchUser":
			SearchUser_name(request, response);
			break;
		case "/selectUser":
			showSelectedUserProducts(request, response);
			break;
		case "/AssignProdToUser":
			try {
				assignDeleteProductOfUser(request, response, true);
				showSelectedUserProducts(request, response);				
			} catch (SQLException | IOException e1) {
				System.out.print("Hello here is the problem");
				// TODO Auto-generated catch block
				e1.printStackTrace();
			}
			break;
		case "/deleteUserProduct":
			try {
				assignDeleteProductOfUser(request, response, false);
				showSelectedUserProducts(request, response);
			} catch (SQLException | IOException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			break;
		case "/showUsers":
			showUserForm(request, response);
			break;
		case "/searchUnassProduct":
			searchProdByName(request, response);
			break;

		// user
		case "/registerNewUser":
			insertNewUser(request, response);
			break;
		case "/welcomeUser":
			showUserWelcomePage(request, response);
			break;

		case "/reportProduct":
			try {
				sendProductToMaintain(request, response);
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			break;
		}
	}

	private void insertNewUser(HttpServletRequest request, HttpServletResponse response) {
		String name = request.getParameter("name");
		String mail = request.getParameter("email");
		String pass = request.getParameter("pwd");
		String dpt = request.getParameter("dept");
		String mob = request.getParameter("phno");
		try {
			userDAO.addNewUser(name, mail, pass, dpt, mob);
			RequestDispatcher dispatcher = request.getRequestDispatcher("Login.jsp");
			dispatcher.forward(request, response);
		} catch (ServletException | IOException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e1) {
			// TODO Auto-generated catch block
			e1.printStackTrace();
		}

	}

	private void selectedByAdminForMaintainanace(HttpServletRequest request, HttpServletResponse response) {
		String pid = request.getParameter("pid");
		int aid = adminDAO.getAdminId((String) request.getSession(false).getAttribute("myadmin"));
		mdao.selectedToMaintain(pid, aid);
		RequestDispatcher dispatcher = request.getRequestDispatcher("WelcomeAdmin.jsp");
		try {
			dispatcher.forward(request, response);
		} catch (ServletException | IOException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

	private void maintenanceSuccess(HttpServletRequest request, HttpServletResponse response) {
		// TODO Auto-generated method stub
		String pid = request.getParameter("prodid");
		mdao.maintenenceDone(pid);
		try {
			request.getRequestDispatcher("WelcomeAdmin.jsp").include(request, response);
		} catch (ServletException | IOException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}

	private void sendProductToMaintain(HttpServletRequest request, HttpServletResponse response)
			throws SQLException, ServletException, IOException {
		// TODO Auto-generated method stub
		int uid = userDAO.getUserId((String) request.getSession(false).getAttribute("myuser"));
		String pid = (String) request.getSession(false).getAttribute("prodid");
		String rep = (String) request.getParameter("issueInProduct");
		mdao.setValues(uid, pid, rep);
		request.setAttribute("info", "Report Sent Successfully");
		response.sendRedirect("welcomeUser");
	}

	private void showUserWelcomePage(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		String name = (String) request.getSession(false).getAttribute("myuser");
		List<User> UserList = userDAO.searchAllUsers(name);
		List<Product> productsList = productDAO.selectAllProducts(userDAO.getUserId(name));
		request.setAttribute("userProdList", productsList);
		request.setAttribute("UserList", UserList);
		RequestDispatcher dispatcher = request.getRequestDispatcher("WelcomeUser.jsp");
		dispatcher.forward(request, response);

	}

	private void searchProdByName(HttpServletRequest request, HttpServletResponse response) {
		// TODO Auto-generated method stub

	}

	private void listProduct(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		List<Product> listProd = productDAO.selectAllProducts(0);
		request.setAttribute("listProd", listProd);
		RequestDispatcher dispatcher = request.getRequestDispatcher("Product-list.jsp");
		dispatcher.forward(request, response);
	}

	private void showUserForm(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		List<User> UserList = userDAO.showAllUsers();
		request.setAttribute("UserList", UserList);
		RequestDispatcher dispatcher = request.getRequestDispatcher("UserFile.jsp");
		dispatcher.forward(request, response);
	}

	private void assignDeleteProductOfUser(HttpServletRequest request, HttpServletResponse response, boolean b)
			throws SQLException, IOException, ServletException {
		// TODO Auto-generated method stub
		int uid = Integer.parseInt(request.getParameter("userid"));
		String pid = request.getParameter("pid");
		productDAO.updateProduct(uid, pid, b);
		
	}

	private void showSelectedUserProducts(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		int uid = Integer.parseInt(request.getParameter("userid"));
		String name = request.getParameter("username");
		List<Product> productsList = productDAO.selectAllProducts(uid);
		List<Product> products = productDAO.selectAllProducts(-1);
		request.setAttribute("userProdList", productsList);
		request.setAttribute("unAssignedList", products);
		request.setAttribute("userid", uid);
		request.setAttribute("username", name);

		RequestDispatcher dispatcher = request.getRequestDispatcher("Assign_Product.jsp");
		dispatcher.forward(request, response);

	}

	private void SearchUser_name(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		String username = request.getParameter("srch_name");
		List<User> UserList = userDAO.searchAllUsers(username);

		request.setAttribute("UserList", UserList);
		RequestDispatcher dispatcher = request.getRequestDispatcher("UserFile.jsp");
		dispatcher.forward(request, response);

	}

	private void showForm(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		RequestDispatcher dispatcher = request.getRequestDispatcher("Product-form.jsp");
		dispatcher.forward(request, response);
	}

	private void insertProduct(HttpServletRequest request, HttpServletResponse response) throws IOException {
		String pid = request.getParameter("id");
		String pname = request.getParameter("name");
		String pdesc = request.getParameter("desc");
		String pdate = request.getParameter("date");

		Product p = new Product(pid, pname, pdesc, LocalDate.parse(pdate));
		productDAO.insertProduct(p);
		response.sendRedirect("list");

	}

	private void deleteProduct(HttpServletRequest request, HttpServletResponse response)
			throws SQLException, IOException {
		String pid = request.getParameter("id");
		productDAO.deleteProduct(pid);
		response.sendRedirect("list");

	}

}
