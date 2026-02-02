package vo;

import java.util.Date;

public class RdVO {
    private String researchId;
    private String userId;
    private String modelId;
    private String researchType;
    private String researchTitle;
    private String content;
    private String status;
    private Date regDate;
    private Date updateDate;

    // Getter & Setter
    public String getResearchId() { return researchId; }
    public void setResearchId(String researchId) { this.researchId = researchId; }

    public String getUserId() { return userId; }
    public void setUserId(String userId) { this.userId = userId; }

    public String getModelId() { return modelId; }
    public void setModelId(String modelId) { this.modelId = modelId; }

    public String getResearchType() { return researchType; }
    public void setResearchType(String researchType) { this.researchType = researchType; }

    public String getResearchTitle() { return researchTitle; }
    public void setResearchTitle(String researchTitle) { this.researchTitle = researchTitle; }

    public String getContent() { return content; }
    public void setContent(String content) { this.content = content; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public Date getRegDate() { return regDate; }
    public void setRegDate(Date regDate) { this.regDate = regDate; }

    public Date getUpdateDate() { return updateDate; }
    public void setUpdateDate(Date updateDate) { this.updateDate = updateDate; }
}
