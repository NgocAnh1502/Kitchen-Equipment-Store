package model;

public class DanhMuc {

    private int categoryID;
    private String tenDanhMuc;
    private Integer parentCategoryID;

    public DanhMuc() {
    }

    public DanhMuc(int categoryID, String tenDanhMuc, Integer parentCategoryID) {
        this.categoryID = categoryID;
        this.tenDanhMuc = tenDanhMuc;
        this.parentCategoryID = parentCategoryID;
    }

    public int getCategoryID() {
        return categoryID;
    }

    public void setCategoryID(int categoryID) {
        this.categoryID = categoryID;
    }

    public String getTenDanhMuc() {
        return tenDanhMuc;
    }

    public void setTenDanhMuc(String tenDanhMuc) {
        this.tenDanhMuc = tenDanhMuc;
    }

    public Integer getParentCategoryID() {
        return parentCategoryID;
    }

    public void setParentCategoryID(Integer parentCategoryID) {
        this.parentCategoryID = parentCategoryID;
    }
}
