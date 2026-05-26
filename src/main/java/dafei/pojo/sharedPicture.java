package dafei.pojo;

public class sharedPicture {
    int relationshipId;
    int imageId;

    public sharedPicture(int relationshipId, int imageId) {
        this.relationshipId = relationshipId;
        this.imageId = imageId;
    }

    public int getRelationshipId() {
        return relationshipId;
    }

    public void setRelationshipId(int relationshipId) {
        this.relationshipId = relationshipId;
    }

    public int getImageId() {
        return imageId;
    }

    public void setImageId(int imageId) {
        this.imageId = imageId;
    }
}
