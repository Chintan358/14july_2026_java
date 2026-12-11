package com;

import java.util.regex.Pattern;

public class Validator
{
	public static boolean emailValidator(String email)
	{
		 String EMAIL_REGEX = 
	     "^[a-zA-Z0-9_+&*-]+(?:\\.[a-zA-Z0-9_+&*-]+)*@(?:[a-zA-Z0-9-]+\\.)+[a-zA-Z]{2,7}$";
				 
		 Pattern EMAIL_PATTERN = Pattern.compile(EMAIL_REGEX);
		 
		 return EMAIL_PATTERN.matcher(email).matches();
	}
	
	
}
