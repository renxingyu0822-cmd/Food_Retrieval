package dafei.pojo;

import java.util.List;

public class friendList {
    int relationshipId;
    int friendId1;
    int friendId2;
    String consumerName;
    String avatar;

    public String getConsumerName() {
        return consumerName;
    }

    public void setConsumerName(String consumerName) {
        this.consumerName = consumerName;
    }

    public String getAvatar() {
        return avatar;
    }

    public void setAvatar(String avatar) {
        this.avatar = avatar;
    }

    public int getRelationshipId() {
        return relationshipId;
    }

    public void setRelationshipId(int relationshipId) {
        this.relationshipId = relationshipId;
    }

    public int getFriendId1() {
        return friendId1;
    }

    public void setFriendId1(int friendId1) {
        this.friendId1 = friendId1;
    }

    public int getFriendId2() {
        return friendId2;
    }

    public void setFriendId2(int friendId2) {
        this.friendId2 = friendId2;
    }

}
