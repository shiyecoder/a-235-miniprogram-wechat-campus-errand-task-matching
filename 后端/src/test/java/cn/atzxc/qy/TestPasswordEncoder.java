package cn.atzxc.qy;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.security.crypto.password.PasswordEncoder;

@SpringBootTest
public class TestPasswordEncoder {

    @Autowired
    PasswordEncoder encoder;

    /**
     * 密码加密操作
     */
    @Test
    public void testPasswordEncoder() {
        /*加密*/
        String encode = encoder.encode("123456");
//        String encode2 = encoder.encode("123456");
        System.out.println(encode);
//        System.out.println(encode2);
        /*解密*/
        boolean matches = encoder.matches("123456", "$2a$10$hvs9mzWYpqrjQFJ0TTv6DeUaqve34s7JDxS7/yx5hcwnn4Na63oui");
        System.out.println(matches);
    }





}
