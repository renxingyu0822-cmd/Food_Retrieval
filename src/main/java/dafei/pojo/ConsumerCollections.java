package dafei.pojo;

public class ConsumerCollections {
    int consumerId;
    int imageId;

    public ConsumerCollections(int consumerId, int imageId) {
        this.consumerId = consumerId;
        this.imageId = imageId;
    }

    public int getConsumerId() {
        return consumerId;
    }

    public void setConsumerId(int consumerId) {
        this.consumerId = consumerId;
    }

    public int getImageId() {
        return imageId;
    }

    public void setImageId(int imageId) {
        this.imageId = imageId;
    }
}
