package dafei.mapper;

import dafei.pojo.ImageCount;
import dafei.pojo.foodImageInformation;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface foodImageInformationMapper {
   //一级图片检索
   List<foodImageInformation> getByFTag(int fTag);
   //二级图片检索
   List<foodImageInformation> getBySTag(@Param("fTag")int fTag, @Param("sTag")int sTag);
   //好友分享图片检索
   List<foodImageInformation> getByfriendsId(@Param("friendId1")int friendId1, @Param("friendId2")int friendId2);
   //获取所有图片
   List<foodImageInformation> getAllImage();
   //删除图片
   boolean deleteByImageId(int imageId);
   //各有几张
   List<ImageCount> getCountMessage();
   //按ID查单张
   foodImageInformation selectById(int imageId);
}
