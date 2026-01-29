/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package Helping_Classes;

import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;

/**
 *
 * @author Swaraj
 */
public class Session_Factory {
    static SessionFactory sf;

    public static SessionFactory getSessionFactory(){
        sf=new Configuration().configure("hibernate.cfg.xml").buildSessionFactory();
        return sf;
    }

}
