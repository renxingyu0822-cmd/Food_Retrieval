package dafei.pojo;

public class foodImageInformation {

    int imageId;
    int fTag;
    int sTag;
    String milvusIndex;
    String imageData;


    public foodImageInformation(int imageId,int fTag,int sTag,String milvusIndex,String imageData) {
        this.imageId = imageId;
        this.fTag = fTag;
        this.sTag = sTag;
        this.milvusIndex = milvusIndex;
        this.imageData = imageData;
    }


    

    public int getImageId() {
        return imageId;
    }

    public void setImageId(int imageId) {
        this.imageId = imageId;
    }

    public int getfTag() {
        return fTag;
    }

    public void setfTag(int fTag) {
        this.fTag = fTag;
    }

    public int getsTag() {
        return sTag;
    }

    public void setsTag(int sTag) {
        this.sTag = sTag;
    }

    public String getMilvusIndex() {
        return milvusIndex;
    }

    public void setMilvusIndex(String milvusIndex) {
        this.milvusIndex = milvusIndex;
    }

    public void setImageData(String imageData) {
        this.imageData = imageData;
    }

    public String getImageData(){return imageData;}

    public String getDisplayName() {
        if (imageData == null) return "";
        String path = imageData.replace('\\', '/');
        String filename = path.contains("/") ? path.substring(path.lastIndexOf('/') + 1) : path;
        String noExt = filename.contains(".") ? filename.substring(0, filename.lastIndexOf('.')) : filename;
        if (noExt.startsWith("food2k_")) {
            String dir = path.contains("/") ? path.substring(0, path.lastIndexOf('/')) : path;
            return dir.contains("/") ? dir.substring(dir.lastIndexOf('/') + 1) : dir;
        }
        // strip trailing " 01" / " 02" etc.
        return noExt.replaceAll("\\s+\\d+$", "");
    }
}
