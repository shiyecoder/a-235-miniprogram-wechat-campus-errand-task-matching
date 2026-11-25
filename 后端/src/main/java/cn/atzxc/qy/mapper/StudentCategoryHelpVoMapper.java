package cn.atzxc.qy.mapper;

import cn.atzxc.qy.domain.StudentsHelp;
import cn.atzxc.qy.domain.vo.StudentCategoryHelpVo;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.*;

import java.util.List;

/**
 * 万能广场的mapper
 */
@Mapper
public interface StudentCategoryHelpVoMapper {


    List<StudentCategoryHelpVo> getStudentCategoryHelpVoList();

    List<StudentCategoryHelpVo> getMyStudentCategoryHelpVoList(Long userid);


    StudentCategoryHelpVo getStudentCategoryHelpVoById(Long id);

    int insertStudentHelp(StudentCategoryHelpVo sHelp);


}
