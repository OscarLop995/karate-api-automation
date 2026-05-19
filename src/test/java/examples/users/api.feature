Feature: sample karate test script with automationexercise.com

  Background:
    * url 'https://automationexercise.com/api'

  Scenario: get all products and then get the first product by id
    Given path 'productsList'
    When method get
    Then status 200

    * def first = response.products[0]


  Scenario: successful login
    * def user =
      """
      {
        "email": "testuser@gmail,com",
        "password": "1234"
      }
      """

    Given path 'verifyLogin'
    And request user
    When method post
    Then status 200
  