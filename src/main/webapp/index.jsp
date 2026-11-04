<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title></title>
    <meta name="description" content="">
    <meta name="viewport" content="width=device-width">

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/normalize.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/main.css">
    <script>window.contextPath = "${pageContext.request.contextPath}";</script>
    <script src="${pageContext.request.contextPath}/js/app.js" defer></script>
</head>
<body>
    <div id='wrapper'>
        <section class='api-section'>
            <div class='grid-3'>
                <div id='api-input-container' class='col-1'>
                    <h3 class='section-title' style='padding-top:0px;background:#005588;color:white;'>
                        <img style='position:relative;top:10px;' height="30px" src="${pageContext.request.contextPath}/img/uspslogo.png"/>
                    </h3>
                    <hr class='section-title-hr'/>
                    <div id='method-selection'>
                        <input type='radio' name='method' id='validate-method-radio' checked value='validate'/>
                        <label for='validate-method-radio'>Validate</label>
                        <input type='radio' name='method' id='citystate-method-radio' value='citystate'/>
                        <label for='citystate-method-radio'>City/State</label>
                        <input type='radio' name='method' id='inquiry-method-radio' value='inquiry'/>
                        <label for='inquiry-method-radio'>Zip 9</label>
                    </div>
                    <form data-method='validate' autocomplete="off">
                        <div class='f13px-333' style='margin:20px 10px 0 10px'>
                            Enter an address below to retrieve the USPS corrected version. In order to obtain a match Address Line 1 must be supplied with either City/State or Zip5.
                        </div>
                        <ul class='input-list'>
                            <li>
                                <label>Address Line 1</label>
                                <input name='addr1' type='text'/>
                            </li>
                            <li>
                                <label>Address Line 2</label>
                                <input name='addr2' type='text'/>
                            </li>
                            <li>
                                <label>City</label>
                                <input name='city' type='text'/>
                            </li>
                            <li>
                                <label>State</label>
                                <select name="state">
                                    <option value=""></option>
                                    <option value="AA">U.S. Armed Forces - Americas</option>
                                    <option value="AE">U.S. Armed Forces - Europe</option>
                                    <option value="AP">U.S. Armed Forces - Pacific</option>
                                    <option value="AL">Alabama</option>
                                    <option value="AK">Alaska</option>
                                    <option value="AZ">Arizona</option>
                                    <option value="AR">Arkansas</option>
                                    <option value="CA">California</option>
                                    <option value="CO">Colorado</option>
                                    <option value="CT">Connecticut</option>
                                    <option value="DE">Delaware</option>
                                    <option value="DC">District of Columbia</option>
                                    <option value="FL">Florida</option>
                                    <option value="GA">Georgia</option>
                                    <option value="HI">Hawaii</option>
                                    <option value="ID">Idaho</option>
                                    <option value="IL">Illinois</option>
                                    <option value="IN">Indiana</option>
                                    <option value="IA">Iowa</option>
                                    <option value="KS">Kansas</option>
                                    <option value="KY">Kentucky</option>
                                    <option value="LA">Louisiana</option>
                                    <option value="ME">Maine</option>
                                    <option value="MD">Maryland</option>
                                    <option value="MA">Massachusetts</option>
                                    <option value="MI">Michigan</option>
                                    <option value="MN">Minnesota</option>
                                    <option value="MS">Mississippi</option>
                                    <option value="MO">Missouri</option>
                                    <option value="MT">Montana</option>
                                    <option value="NE">Nebraska</option>
                                    <option value="NV">Nevada</option>
                                    <option value="NH">New Hampshire</option>
                                    <option value="NJ">New Jersey</option>
                                    <option value="NM">New Mexico</option>
                                    <option selected="selected" value="NY">New York</option>
                                    <option value="NC">North Carolina</option>
                                    <option value="ND">North Dakota</option>
                                    <option value="OH">Ohio</option>
                                    <option value="OK">Oklahoma</option>
                                    <option value="OR">Oregon</option>
                                    <option value="PA">Pennsylvania</option>
                                    <option value="PR">Puerto Rico</option>
                                    <option value="RI">Rhode Island</option>
                                    <option value="SC">South Carolina</option>
                                    <option value="SD">South Dakota</option>
                                    <option value="TN">Tennessee</option>
                                    <option value="TX">Texas</option>
                                    <option value="UT">Utah</option>
                                    <option value="VT">Vermont</option>
                                    <option value="VA">Virginia</option>
                                    <option value="WA">Washington</option>
                                    <option value="WV">West Virginia</option>
                                    <option value="WI">Wisconsin</option>
                                    <option value="WY">Wyoming</option>
                                </select>
                            </li>
                            <li>
                                <label>Zip 5</label>
                                <input name='zip5' maxlength="5" type='text'/>
                            </li>
                            <li>
                                <button style='margin-top:10px;' class='submit'>Validate Address</button>
                            </li>
                        </ul>
                    </form>
                    <form data-method='citystate' autocomplete="off" hidden>
                        <div class='f13px-333' style='margin:20px 10px 0 10px'>
                            Enter a Zip 5 to retrieve the corresponding city and state of that Zip.<br/><br/>
                        </div>
                        <ul class='input-list'>
                            <li>
                                <label>Zip 5</label>
                                <input name='zip5' maxlength='5' type='text'/>
                            </li>
                            <li>
                                <button style='margin-top:10px;' class='submit'>City State Inquiry</button>
                            </li>
                        </ul>
                    </form>
                    <form data-method='inquiry' autocomplete="off" hidden>
                        <div class='f13px-333' style='margin:20px 10px 0 10px'>
                            Enter a Zip 9 code to retrieve matching address records.<br/><br/>
                            Note that the Zip 9 code does not necessarily map to a specific address.
                        </div>
                        <ul class='input-list'>
                            <li>
                                <label>Zip 5</label>
                                <input name='zip5' maxlength="5" type='text'/>
                            </li>
                            <li>
                                <label>Zip 4</label>
                                <input name='zip4' maxlength="4" type='text'/>
                            </li>
                            <li>
                                <button style='margin-top:10px;' class='submit'>Zip 9 Inquiry</button>
                            </li>
                        </ul>
                    </form>
                </div>

                <div id='api-response-container' class='col-2' hidden>
                    <div id='citystate-response' hidden>
                        <h3 class='section-title'></h3>
                        <hr class='section-title-hr'/>
                        <div class='section-row f13px-333' style='padding-right:20px;'>
                            <p data-field='message'></p>
                        </div>
                        <div data-if-success>
                            <hr/>
                            <div class='section-row f16px-333'>
                                <p data-field='cityStateLine'></p>
                            </div>
                            <hr/>
                            <div class='section-row f13px-333'>
                                <p><label class='dd'>City Name:</label> <span data-field='cityName'></span></p>
                                <p><label class='dd'>City Abbreviation:</label> <span data-field='cityAbbr'></span></p>
                                <p><label class='dd'>Zipcode:</label> <span data-field='zipCode'></span></p>
                                <p><label class='dd'>State Abbreviation:</label> <span data-field='stateAbbr'></span></p>
                                <p><label class='dd'>Mailing Name Indicator:</label> <span data-field='mailingNameInd'></span></p>
                                <p><label class='dd'>Preferred City:</label> <span data-field='preferredCity'></span></p>
                                <p><label class='dd'>County Name:</label> <span data-field='countyName'></span></p>
                                <p><label class='dd'>Zip Class Code:</label> <span data-field='zipClassDesc'></span></p>
                                <p><label class='dd'>Facility Code:</label> <span data-field='facility'></span></p>
                            </div>
                        </div>
                    </div>

                    <div id='address-response' hidden>
                        <h3 class='section-title'></h3>
                        <hr class='section-title-hr'/>
                        <div class='section-row f13px-333' style='padding-right:20px;'>
                            <p data-field='statusDesc'></p>
                        </div>
                        <hr/>
                        <div data-if-success>
                            <div class='section-row f16px-333'>
                                <p><span data-field='addr1'></span><br/><span data-field='cityStateZip'></span></p>
                            </div>
                            <hr/>
                            <div class='section-row f13px-333'>
                                <p><label class='dd'>City Abbreviation:</label> <span data-field='cityAbbr'></span></p>
                                <p><label class='dd'>FIPS County:</label> <span data-field='fipsCounty'></span></p>
                                <p><label class='dd'>PO Location:</label> <span data-field='poLocation'></span></p>
                                <p><label class='dd'>Carrier Route:</label> <span data-field='carrierRoute'></span></p>
                                <p><label class='dd'>Delivery Point Bar Code:</label> <span data-field='deliveryBarCode'></span></p>
                            </div>
                            <hr/>
                        </div>
                        <div id='footnotes-container' hidden>
                            <div class='section-row' id='footnotes' style='font-size:13px;'></div>
                            <hr/>
                        </div>
                        <div id='address-records-container' hidden>
                            <div class='section-row'>
                                <p><span style='font-size:13px;font-weight:bold;color:#058;'>Matching Address Records</span></p>
                            </div>
                            <table class='light-table'>
                                <thead>
                                <tr>
                                    <th colspan="2">Record</th>
                                    <th colspan="3">Building</th>
                                    <th colspan="4">Street</th>
                                    <th colspan="4">Secondary</th>
                                    <th colspan="1">Zip5</th>
                                    <th colspan="2">Zip4</th>
                                </tr>
                                <tr>
                                    <th>ID</th>
                                    <th>Type</th>
                                    <th>Low</th>
                                    <th>High</th>
                                    <th>Parity</th>
                                    <th>Pre</th>
                                    <th>Name</th>
                                    <th>Suffix</th>
                                    <th>Post</th>
                                    <th>Unit</th>
                                    <th>Low</th>
                                    <th>High</th>
                                    <th>Parity</th>
                                    <th></th>
                                    <th>Low</th>
                                    <th>High</th>
                                </tr>
                                </thead>
                                <tbody id='address-records'></tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    </div>
</body>
</html>
