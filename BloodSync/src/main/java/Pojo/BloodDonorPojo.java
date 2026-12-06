package Pojo;

public class BloodDonorPojo {

    private int donorId;
    private String name;
    private String bloodType;
    private String city;
    private String contact;
    private int bloodUnits;

    public BloodDonorPojo() {
    }

    public BloodDonorPojo(int donorId, String name, String bloodType,
                          String city, String contact, int bloodUnits) {

        this.donorId = donorId;
        this.name = name;
        this.bloodType = bloodType;
        this.city = city;
        this.contact = contact;
        this.bloodUnits = bloodUnits;
    }

    public int getDonorId() {
        return donorId;
    }

    public void setDonorId(int donorId) {
        this.donorId = donorId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getBloodType() {
        return bloodType;
    }

    public void setBloodType(String bloodType) {
        this.bloodType = bloodType;
    }

    public String getCity() {
        return city;
    }

    public void setCity(String city) {
        this.city = city;
    }

    public String getContact() {
        return contact;
    }

    public void setContact(String contact) {
        this.contact = contact;
    }

    public int getBloodUnits() {
        return bloodUnits;
    }

    public void setBloodUnits(int bloodUnits) {
        this.bloodUnits = bloodUnits;
    }
}