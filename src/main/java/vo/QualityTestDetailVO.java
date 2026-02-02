package vo;

public class QualityTestDetailVO {
    private int test_detail_id, test_id, test_ea;
    private String test_item_name, test_result;

    public int getTest_detail_id() { return test_detail_id; }
    public void setTest_detail_id(int test_detail_id) { this.test_detail_id = test_detail_id; }

    public int getTest_id() { return test_id; }
    public void setTest_id(int test_id) { this.test_id = test_id; }

    public int getTest_ea() { return test_ea; }
    public void setTest_ea(int test_ea) { this.test_ea = test_ea; }

    public String getTest_item_name() { return test_item_name; }
    public void setTest_item_name(String test_item_name) { this.test_item_name = test_item_name; }

    public String getTest_result() { return test_result; }
    public void setTest_result(String test_result) { this.test_result = test_result; }
}
