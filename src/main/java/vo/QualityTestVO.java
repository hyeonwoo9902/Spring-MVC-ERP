package vo;

import java.util.List;

public class QualityTestVO {
    private int test_id, production_id;
    private String test_date, final_result, test_remark;

    private List<QualityTestDetailVO> detailList;

    public int getTest_id() { return test_id; }
    public void setTest_id(int test_id) { this.test_id = test_id; }

    public int getProduction_id() { return production_id; }
    public void setProduction_id(int production_id) { this.production_id = production_id; }

    public String getTest_date() { return test_date; }
    public void setTest_date(String test_date) { this.test_date = test_date; }

    public String getFinal_result() { return final_result; }
    public void setFinal_result(String final_result) { this.final_result = final_result; }

    public String getTest_remark() { return test_remark; }
    public void setTest_remark(String test_remark) { this.test_remark = test_remark; }

    public List<QualityTestDetailVO> getDetailList() { return detailList; }
    public void setDetailList(List<QualityTestDetailVO> detailList) { this.detailList = detailList; }
}
