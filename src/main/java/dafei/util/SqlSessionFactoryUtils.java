package dafei.util;

import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;

import java.io.IOException;
import java.io.InputStream;

public class SqlSessionFactoryUtils {

    private static org.apache.ibatis.session.SqlSessionFactory SqlSessionFactory;

    static {
        try{
            String resource = "mybatis-config";
            InputStream inputStream = Resources.getResourceAsStream(resource);
            SqlSessionFactory = new SqlSessionFactoryBuilder().build(inputStream);
        }catch (IOException e){
            e.printStackTrace();
        }
    }


    public static org.apache.ibatis.session.SqlSessionFactory getSqlSessionFactory(){
        return SqlSessionFactory;
    }
}
