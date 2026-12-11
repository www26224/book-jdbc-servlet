package com.util;

import com.common.OnlineCounter;
import jakarta.servlet.annotation.WebListener;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.HttpSessionEvent;
import jakarta.servlet.http.HttpSessionListener;

@WebListener
public class OnlineCounterListener implements HttpSessionListener {
    public void sessionCreated(HttpSessionEvent hse){
        OnlineCounter.raise();
    }

    public void sessionDestroyed(HttpSessionEvent hse){
        OnlineCounter.reduce();
    }
}
