// ignore_for_file: constant_identifier_names

class LocalStorageKey {
  //!theme
  static const String THEME_KEY = "theme_key";
  static const String THEME_MODE_KEY = "theme_mode_key";
  //! validator
  static const String USER_TOKEN_KEY = "user_token_key"; //! barrier token
  //! user roll  (eg 1,2,3)
  static const String USER_ROLL_ID_KEY = "user_roll_id_key";

  static const String USER_DEPARTMENT_ID_KEY = "user_department_id_key";
  static const String USER_ROLL_NAME_KEY = "user_department_name_key";
  //! user roll type (eg sales executive, sales manager)
  static const String USER_ROLL_TYPE_KEY = "user_roll_type_key";
  static const String USER_ID_KEY = "user_id_key"; //! user id
  static const String USER_NAME_KEY = "user_name_key"; //! user name
  static const String USER_NUMBER_KEY = "user_number_key"; //! user number

  //* attendence
  static const String IS_MARKED_IN_TIME = "is_marked_in_time";
  static const String IS_MARKED_OUT_TIME = "is_marked_out_time";
  static const String CHECKOUT_PENDING_KEY = "checkout_pending_key";

  static const String LAST_ACTIVE_CUSTOMER_JSON = "LAST_ACTIVE_CUSTOMER_JSON";
}
