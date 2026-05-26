package dafei.mapper;



import dafei.pojo.ConsumerCollections;
import dafei.pojo.foodImageInformation;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface consumerCollectionsMapper {

    //查询收藏图片
    List<foodImageInformation> selectByConsumerId(@Param("consumerId") int consumerId);
    //添加收藏图片
    void add(ConsumerCollections add);
    //删除收藏图片
    void deleteById(@Param("consumerId") int consumerId,@Param("imageId") int imageId);
    //查找是否重复
    ConsumerCollections repeatOrNot(@Param("consumerId") int consumerId,@Param("imageId") int imageId);


}
