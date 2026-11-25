package cn.atzxc.qy;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
@MapperScan("cn.atzxc.qy.mapper")
public class QyApplication {

    public static void main(String[] args) {
        SpringApplication.run(QyApplication.class, args);
    }

}






