package dafei.service;

import dafei.mapper.ManagerMapper;
import dafei.pojo.Manager;
import dafei.util.SqlSessionFactoryUtils;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;

public class ManagerService {

    public Manager selectByManagerId(String managerName,String managerPassword)
    {

        SqlSessionFactory factory = SqlSessionFactoryUtils.getSqlSessionFactory();
        SqlSession sqlSession = factory.openSession();
        ManagerMapper mapper = sqlSession.getMapper(ManagerMapper.class);
        Manager manager = mapper.selectByManagerId(managerName,managerPassword);
        return manager;
    }

}
