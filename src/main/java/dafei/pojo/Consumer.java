package dafei.pojo;

public class Consumer {
    int consumerId;
    String consumerName;
    int gender;
    int age;
    int consumerGrade;
    String password;
    int money;
    String avatar;


    public Consumer() {}

    public Consumer(int consumerId, String consumerName, int gender, int age, int consumerGrade, String password, int money) {
        this.consumerId = consumerId;
        this.consumerName = consumerName;
        this.gender = gender;
        this.age = age;
        this.consumerGrade = consumerGrade;
        this.password = password;
        this.money = money;
    }

    public Consumer(String consumerName, int gender, int age, int consumerGrade, String password, int money) {
        this.consumerId = 0;
        this.consumerName = consumerName;
        this.gender = gender;
        this.age = age;
        this.consumerGrade = consumerGrade;
        this.password = password;
        this.money = money;
    }


    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    @Override
    public String toString() {
        return "Consumer{" +
                "consumerId='" + consumerId + '\'' +
                ", consumerName='" + consumerName + '\'' +
                ", gender=" + gender +
                ", age=" + age +
                ", consumerGrade=" + consumerGrade +
                ", password='" + password + '\'' +
                ", money=" + money +
                '}';
    }

    public int getConsumerId() {
        return consumerId;
    }

    public void setConsumerId(int consumerId) {
        this.consumerId = consumerId;
    }

    public String getConsumerName() {
        return consumerName;
    }

    public void setConsumerName(String consumerName) {
        this.consumerName = consumerName;
    }

    public int getGender() {
        return gender;
    }

    public void setGender(int gender) {
        this.gender = gender;
    }

    public int getAge() {
        return age;
    }

    public void setAge(int age) {
        this.age = age;
    }

    public int getConsumerGrade() {
        return consumerGrade;
    }

    public void setConsumerGrade(int consumerGrade) {
        this.consumerGrade = consumerGrade;
    }

    public int getMoney() {
        return money;
    }

    public void setMoney(int money) {
        this.money = money;
    }

    public String getAvatar() {
        return avatar;
    }

    public void setAvatar(String avatar) {
        this.avatar = avatar;
    }
}
