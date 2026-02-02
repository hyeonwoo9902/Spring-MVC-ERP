	package com.kh.erp;
	
	import java.io.File;
	import java.io.FileInputStream;
	import java.io.IOException;
	import java.io.OutputStream;
	import java.net.URLEncoder;
	import java.text.SimpleDateFormat;
	import java.util.List;
	import java.util.UUID;
	
	import javax.servlet.http.HttpServletRequest;
	import javax.servlet.http.HttpServletResponse;
	
	import org.springframework.beans.factory.annotation.Autowired;
	import org.springframework.mail.javamail.JavaMailSender;
	import org.springframework.stereotype.Controller;
	import org.springframework.ui.Model;
	import org.springframework.web.bind.annotation.PathVariable;
	import org.springframework.web.bind.annotation.RequestMapping;
	import org.springframework.web.bind.annotation.RequestMethod;
	import org.springframework.web.bind.annotation.RequestParam;
	import org.springframework.web.multipart.MultipartFile;
	
	import dao.EstimatewriterDAO;
	import path.ViewPathCall;
	import vo.EstimatewriterVO;
	
	@Controller
	public class EstimatewriterController {
	
	    private String view = ViewPathCall.VIEW_ESTIMATEWRITER;
	    private EstimatewriterDAO estimatewriterDAO;
	   
	
	    @Autowired
	    private JavaMailSender mailSender;
	
	    // 생성자: DAO 주입
	    public EstimatewriterController(EstimatewriterDAO estimatewriterDAO) {
	        this.estimatewriterDAO = estimatewriterDAO;
	    }
	    
	    // 상세 목록(뷰)
	    @RequestMapping("/estimatewriter/view.do")
	    public String view(Model model) {
	        List<EstimatewriterVO> list2 = estimatewriterDAO.selectList();
	        model.addAttribute("list", list2);
	        return view + "estimateview.jsp";
	    }
	
	    // 견적/문의 목록
	    @RequestMapping("/estimatewriter.do")
	    public String estlist(Model model) {
	        List<EstimatewriterVO> list = estimatewriterDAO.selectList();
	        model.addAttribute("list", list);
	        return view + "estimatewriter.jsp";
	    }
	
	    // 견적/문의 등록 (파일 업로드)
	    @RequestMapping(value = "/estimateWrite.do", method = RequestMethod.POST)
	    public String estimateWrite(EstimatewriterVO vo,
	                                @RequestParam("file1") MultipartFile file,
	                                HttpServletRequest request) {
	        // 파일 저장 경로 설정 (톰캣 webapp/upload/estimatewriter)
	        String uploadDir = request.getSession().getServletContext().getRealPath("/upload/estimatewriter/");
	        File dir = new File(uploadDir);
	        if (!dir.exists()) dir.mkdirs();
	
	        String filePath = "";
	        if (file != null && !file.isEmpty()) {
	            // UUID로 파일명 충돌 방지
	            String uuidFileName = UUID.randomUUID().toString() + "_" + file.getOriginalFilename();
	            File saveFile = new File(uploadDir, uuidFileName);
	            try {
	                file.transferTo(saveFile);
	                filePath = "/upload/estimatewriter/" + uuidFileName; // DB에 저장되는 파일 경로
	            } catch (Exception e) {
	                e.printStackTrace();
	            }
	        }
	        vo.setFile_path(filePath);
	
	        // PK(아이디) 생성
	        String esimatewId = "EW" + new SimpleDateFormat("yyyyMMddHHmmss").format(new java.util.Date())
	                + (int) (Math.random() * 1000);
	        vo.setEsimatew_id(esimatewId);
	
	        // 등록 (insert)
	        estimatewriterDAO.insert(vo);
	
	        return "redirect:/estimatewriter.do";
	    }
	
	    // 파일 다운로드 처리
	    @RequestMapping("/download/estimatewriter/{fileName:.+}")
	    public void download(@PathVariable String fileName, HttpServletResponse response, HttpServletRequest request) throws IOException {
	        String uploadDir = request.getSession().getServletContext().getRealPath("/upload/estimatewriter/");
	        File file = new File(uploadDir, fileName);
	        if (!file.exists()) {
	            response.setStatus(HttpServletResponse.SC_NOT_FOUND);
	            return;
	        }
	        response.setContentType("application/octet-stream");
	        response.setHeader("Content-Disposition", "attachment; filename=\"" + URLEncoder.encode(fileName, "UTF-8") + "\"");
	        try (FileInputStream fis = new FileInputStream(file); OutputStream os = response.getOutputStream()) {
	            byte[] buffer = new byte[8192];
	            int n;
	            while ((n = fis.read(buffer)) > 0) {
	                os.write(buffer, 0, n);
	            }
	        }
	    }
	
	
	 // 선택 견적 답변완료 처리
	    @RequestMapping(value = "/estimatewriter/batchReplyComplete.do", method = RequestMethod.POST)
	    public String batchReplyComplete(@RequestParam("estimate_ids") List<String> estimateIds) {
	        for (String id : estimateIds) {
	            estimatewriterDAO.updateStatus(id, "완료");
	        }
	        return "redirect:/estimatewriter/view.do";

	    }

	    
	}
