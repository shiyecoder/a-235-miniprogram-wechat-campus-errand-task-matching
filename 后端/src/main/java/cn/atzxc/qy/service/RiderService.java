package cn.atzxc.qy.service;

import cn.atzxc.qy.domain.Rider;

public interface RiderService {
    Rider getRiderInfo(String token) throws Exception;

    int submitRider(String token,Rider rider) throws Exception;

    Rider getUserAuthState(String token) throws Exception;

    int resubmit(String token, Rider rider) throws Exception;
}
