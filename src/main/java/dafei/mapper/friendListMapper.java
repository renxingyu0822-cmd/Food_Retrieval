
package dafei.mapper;


import dafei.pojo.*;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface friendListMapper {

    List<friendList> selectByConsumerId(@Param("consumerId") int consumerId);

    int getRelationshipIdByFriendsId(@Param("friendId1") int friendId1,@Param("friendId2") int friendId2);

    void addShareImage(sharedPicture add);

    void deleteByRelationship(int relationshipId);

    void deleteRelationshipInSharedpicture(int relationshipId);

    void addFriends(newfriend add);

}
