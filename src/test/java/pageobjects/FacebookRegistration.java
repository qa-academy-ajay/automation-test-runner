package pageobjects;

import library.selenium.core.Element;
import library.selenium.exec.BasePO;
import org.openqa.selenium.By;


public class FacebookRegistration extends BasePO {

    private final By testTable = By.id("customers");
    private final By company = By.xpath("//a[@title='Jobs Posted By Top Companies']");
    private final By dropdown = By.xpath("//ul[@class='dropdown-menu test' and @aria-labelledby='menu1']");
    private final By register = By.xpath("//a[text()='Create New Account']");
    private final By searchByPinBtn = By.xpath("//div[text()='Search by PIN']");
    private final By searchByPinInput = By.xpath("//input[@placeholder='Enter your PIN']");
    private final By searchBtn = By.xpath("//button[normalize-space()='Search']");
//    private final By username = By.xpath("//input[@name='email']");
    private final By username = By.id("idcta-username");
    private final By password = By.xpath("//input[@id='pass']");
    private final By firstname = By.name("firstname");
    private final By lastname = By.name("lastname");
    private final By mobile = By.xpath("//input[@aria-label='Mobile number or email address']");
    private final By day = By.xpath("//select[@title='Day']");
    private final By month = By.xpath("//select[@title='Month']");
    private final By year = By.xpath("//select[@title='Year']");
    private final By sex = By.name("sex");
    private final By radio = By.xpath("//span[@data-type='radio']//input");
    private final By tableLoc = By.xpath("//div[@class='ui-grid-contents-wrapper']");
    private final By headerLoc = By.xpath("//div/span[@class='ui-grid-header-cell-label ng-binding']");
    private final By rowLoc = By.xpath("//div[@class='ui-grid-canvas']/div");
    private final By colLoc = By.xpath("//div[@role='gridcell']");

    public Element testTable() {
        return $(testTable);
    }

    public Element dropdown() {

        return $(dropdown);
    }

    public Element company() {
        return $(company);
    }

    public Element register() {
        return $(register);
    }

    public Element searchByPinBtn() {
        return $(searchByPinBtn);
    }

    public Element searchBtn() {
        return $(searchBtn);
    }

    public Element searchByPinInput() {
        return $(searchByPinInput);
    }

    public Element username() {
        return $(username);
    }

    public Element password() {
        return $(password);
    }

    public Element firstname() {
        return $(firstname);
    }

    public Element lastname() {
        return $(lastname);
    }

    public Element mobile() {
        return $(mobile);
    }

    public Element day() {
        return $(day);
    }

    public Element month() {
        return $(month);
    }

    public Element year() {
        return $(year);
    }

    public Element sex() {
        return $(sex);
    }

    public Element radio() {
        return $(radio);
    }

    public Element tableLoc() {
        return $(tableLoc);
    }

    public Element headerLoc() {
        return $(headerLoc);
    }

    public Element rowLoc() {
        return $(rowLoc);
    }

    public Element colLoc() {
        return $(colLoc);
    }


}
