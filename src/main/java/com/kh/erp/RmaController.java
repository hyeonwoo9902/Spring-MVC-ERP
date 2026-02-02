package com.kh.erp;

import java.io.File;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.context.annotation.Bean;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartResolver;
import org.springframework.web.multipart.commons.CommonsMultipartResolver;


import dao.RmaDAO;
import dao.UserEmployeesDAO;
import path.ViewPathCall;

import vo.RmaVO;
import vo.User_employeesVO;

@Controller
public class RmaController {

    private String view = ViewPathCall.VIEW_RMA_LIST;
    private RmaDAO rmadao;
    private UserEmployeesDAO userEmployeesdao;
   

    public RmaController(RmaDAO rmadao, UserEmployeesDAO userEmployeesdao ) {
        this.rmadao = rmadao;
        this.userEmployeesdao = userEmployeesdao;
      
    }

    // 리스트
    @RequestMapping("/rma_list.do")
    public String rmaList(@RequestParam(value="keyword", required=false) String keyword, Model model) {
        List<RmaVO> list = rmadao.selectList(keyword);
        model.addAttribute("list", list);
        model.addAttribute("keyword", keyword);
        return view + "rma_list.jsp";
    }

    // 등록/수정 폼 이동
    @RequestMapping("/rma_form.do")
    public String rmaForm(Model model, @RequestParam(value = "rma_id", required = false) String rma_id) {
        // 담당자(부서 40)만 추출
        List<User_employeesVO> allUsers = userEmployeesdao.selectList();
        List<User_employeesVO> list1 = new ArrayList<User_employeesVO>();
        for (User_employeesVO u : allUsers) {
            if (u.getDepartment_id() == 40)
                list1.add(u);
        }
        model.addAttribute("list1", list1);

        // 📌 order_id 리스트만 production_plan에서 조회
        List<String> list2 = rmadao.selectOrderListOnly(); // DAO 메서드 필요
        model.addAttribute("list2", list2);

        // 수정 or 등록 구분
        if (rma_id != null && !rma_id.isEmpty()) {
            RmaVO vo = rmadao.selectOne(rma_id);
            model.addAttribute("vo", vo);
            model.addAttribute("mode", "edit");
        } else {
            model.addAttribute("mode", "add");
        }

        return view + "rmaForm.jsp";
    }

    // 등록(Insert)
    @RequestMapping("/rmaAdd.do")
    public String rmaAdd(RmaVO vo, @RequestParam(value="image_file", required=false) MultipartFile file, HttpServletRequest request) {
        if (file != null && !file.isEmpty()) {
            // 1. 업로드 경로 (윈도우 지정 경로)
            String uploadPath = "C:/Users/heeju/OneDrive/사진/카메라 앨범/RMA/";
            File dir = new File(uploadPath);
            if (!dir.exists()) dir.mkdirs();  // 폴더 없으면 생성

            String fileName = file.getOriginalFilename();
            File dest = new File(uploadPath, fileName);
            try {
                file.transferTo(dest);  // 실제 업로드
                // ⭐ DB에는 "경로 없이 파일명만" 저장!
                vo.setImage_path(fileName);
            } catch (Exception e) {
                vo.setImage_path("");
            }
        } else {
            vo.setImage_path("");
        }
        vo.setRma_id("RMA" + new SimpleDateFormat("yyyyMMddHHmmss").format(new Date()));
        rmadao.insert(vo);
        return "redirect:/rma_list.do";
    }

    // 수정(Update)
    @RequestMapping("/rmaEdit.do")
    public String rmaEdit(RmaVO vo, @RequestParam(value="image_file", required=false) MultipartFile file, HttpServletRequest request) {
        if (file != null && !file.isEmpty()) {
            String uploadPath = "C:/Users/heeju/OneDrive/사진/카메라 앨범/RMA/";
            File dir = new File(uploadPath);
            if (!dir.exists()) dir.mkdirs();  // 폴더 없으면 생성

            String fileName = file.getOriginalFilename();
            File dest = new File(uploadPath, fileName);
            try {
                file.transferTo(dest);
                // ⭐ DB에는 파일명만 저장
                vo.setImage_path(fileName);
            } catch (Exception e) {
                vo.setImage_path("");
            }
        } else {
            // 파일 안바꿀 경우 기존 파일명 유지
            if (vo.getImage_path() == null) vo.setImage_path("");
        }
        rmadao.update(vo);
        return "redirect:/rma_list.do";
    }

    // 이미지 파일 미리보기(다운로드)용 Controller
    // 실제 파일에서 이미지 데이터를 읽어 브라우저에 전송
    @RequestMapping("/showImage.do")
    public void showImage(@RequestParam("fileName") String fileName, HttpServletResponse response) throws IOException {
        String filePath = "C:/Users/heeju/OneDrive/사진/카메라 앨범/RMA/" + fileName;  // 실제 파일 저장 경로
        java.io.File file = new java.io.File(filePath);
        if (!file.exists()) {
            response.setStatus(HttpServletResponse.SC_NOT_FOUND);
            return;
        }
        response.setContentType("image/jpeg");
        java.io.FileInputStream fis = null;
        java.io.OutputStream os = null;
        try {
            fis = new java.io.FileInputStream(file);
            os = response.getOutputStream();
            byte[] buffer = new byte[4096];
            int bytesRead;
            while ((bytesRead = fis.read(buffer)) != -1) {
                os.write(buffer, 0, bytesRead);
            }
            os.flush();
        } finally {
            if (fis != null) try { fis.close(); } catch (Exception e) {}
            if (os != null) try { os.close(); } catch (Exception e) {}
        }
    }

    // 삭제(Delete)
    @RequestMapping("/rma_delete.do")
    public String rmaDelete(@RequestParam("rma_id") String rma_id) {
        // 1. DB에서 RMA 정보 조회
        RmaVO vo = rmadao.selectOne(rma_id);

        // 2. 이미지 파일 있으면 실제 파일도 같이 삭제
        if (vo != null && vo.getImage_path() != null && !vo.getImage_path().isEmpty()) {
            String filePath = "C:/Users/heeju/OneDrive/사진/카메라 앨범/RMA/" + vo.getImage_path();
            java.io.File imgFile = new java.io.File(filePath);
            if (imgFile.exists()) {
                imgFile.delete();
            }
        }

        // 3. RMA 데이터(DB) 삭제
        rmadao.delete(rma_id);

        return "redirect:/rma_list.do";
    }

    // 파일업로드 빈 등록 (스프링 multipart)
    @Bean
    public MultipartResolver multipartResolver() {
        return new CommonsMultipartResolver();
    }
}
