# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# Note that this schema.rb definition is the authoritative source for your
# database schema. If you need to create the application database on another
# system, you should be using db:schema:load, not running all the migrations
# from scratch. The latter is a flawed and unsustainable approach (the more migrations
# you'll amass, the slower it'll run and the greater likelihood for issues).
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema.define(version: 20240801124518) do

  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"
  enable_extension "hstore"
  enable_extension "unaccent"
  enable_extension "pg_trgm"

  create_table "absence_justification_attachments", force: :cascade do |t|
    t.integer  "absence_justification_id"
    t.datetime "created_at",                     null: false
    t.datetime "updated_at",                     null: false
    t.string   "attachment_file_name"
    t.string   "attachment_content_type"
    t.integer  "attachment_file_size"
    t.datetime "attachment_updated_at"
    t.string   "attachment_file_name_with_hash"
    t.string   "attachment"
    t.index ["absence_justification_id"], name: "idx_absence_justification_attachs_on_absence_justification_id", using: :btree
  end

  create_table "absence_justifications", force: :cascade do |t|
    t.date     "absence_date",                       null: false
    t.text     "justification"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.date     "absence_date_end",                   null: false
    t.integer  "unity_id"
    t.integer  "classroom_id"
    t.integer  "school_calendar_id"
    t.integer  "teacher_id"
    t.datetime "discarded_at"
    t.integer  "user_id"
    t.boolean  "legacy",             default: false
    t.integer  "class_number"
    t.integer  "period"
    t.index ["classroom_id"], name: "index_absence_justifications_on_classroom_id", using: :btree
    t.index ["discarded_at"], name: "index_absence_justifications_on_discarded_at", using: :btree
    t.index ["school_calendar_id"], name: "index_absence_justifications_on_school_calendar_id", using: :btree
    t.index ["teacher_id"], name: "index_absence_justifications_on_teacher_id", using: :btree
    t.index ["unity_id"], name: "index_absence_justifications_on_unity_id", using: :btree
  end

  create_table "absence_justifications_disciplines", force: :cascade do |t|
    t.integer "discipline_id"
    t.integer "absence_justification_id", null: false
  end

  create_table "absence_justifications_students", force: :cascade do |t|
    t.integer  "student_id",               null: false
    t.integer  "absence_justification_id", null: false
    t.datetime "discarded_at"
    t.index ["absence_justification_id", "student_id", "discarded_at"], name: "absence_justification_id_student_id_idx", unique: true, using: :btree
  end

  create_table "active_searches", force: :cascade do |t|
    t.integer  "student_enrollment_id"
    t.date     "start_date",            null: false
    t.date     "end_date"
    t.integer  "status",                null: false
    t.string   "observations"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.string   "api_code"
    t.datetime "discarded_at"
  end

  create_table "addresses", force: :cascade do |t|
    t.integer  "source_id"
    t.string   "source_type"
    t.string   "zip_code"
    t.string   "street"
    t.integer  "number"
    t.string   "complement"
    t.string   "neighborhood"
    t.string   "city"
    t.string   "state"
    t.string   "country"
    t.string   "latitude"
    t.string   "longitude"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["source_type", "source_id"], name: "index_addresses_on_source_type_and_source_id", unique: true, using: :btree
  end

  create_table "audits", force: :cascade do |t|
    t.integer  "auditable_id"
    t.string   "auditable_type"
    t.integer  "associated_id"
    t.string   "associated_type"
    t.integer  "user_id"
    t.string   "user_type"
    t.string   "username"
    t.string   "action"
    t.text     "audited_changes"
    t.integer  "version",         default: 0
    t.string   "comment"
    t.string   "remote_address"
    t.datetime "created_at"
    t.string   "request_uuid"
    t.index ["associated_type", "associated_id"], name: "associated_index", using: :btree
    t.index ["auditable_type", "auditable_id"], name: "auditable_index", using: :btree
    t.index ["created_at"], name: "index_audits_on_created_at", using: :btree
    t.index ["request_uuid"], name: "index_audits_on_request_uuid", using: :btree
    t.index ["user_id", "user_type"], name: "user_index", using: :btree
  end

  create_table "avaliation_exemptions", force: :cascade do |t|
    t.integer  "avaliation_id"
    t.integer  "student_id"
    t.text     "reason"
    t.datetime "created_at",    null: false
    t.datetime "updated_at",    null: false
    t.datetime "discarded_at"
    t.index ["avaliation_id", "student_id", "discarded_at"], name: "unique_idx_avaliation_exemptions_on_avaliation_and_student", unique: true, using: :btree
    t.index ["discarded_at"], name: "index_avaliation_exemptions_on_discarded_at", using: :btree
    t.index ["student_id"], name: "index_avaliation_exemptions_on_student_id", using: :btree
  end

  create_table "avaliation_recovery_diary_records", force: :cascade do |t|
    t.integer "recovery_diary_record_id"
    t.integer "avaliation_id"
    t.index ["avaliation_id"], name: "index_avaliation_recovery_diary_records_on_avaliation_id", unique: true, using: :btree
    t.index ["recovery_diary_record_id"], name: "index_avaliation_recovery_diary_records_on_recovery_diary_id", unique: true, using: :btree
  end

  create_table "avaliation_recovery_lowest_notes", force: :cascade do |t|
    t.integer  "recovery_diary_record_id", null: false
    t.date     "recorded_at",              null: false
    t.integer  "step_number",              null: false
    t.datetime "created_at",               null: false
    t.datetime "updated_at",               null: false
    t.index ["recovery_diary_record_id"], name: "idx_recovery_diary_record_id_on_recovery_lowest_note", using: :btree
  end

  create_table "avaliations", force: :cascade do |t|
    t.integer  "classroom_id",                      null: false
    t.integer  "discipline_id",                     null: false
    t.integer  "test_setting_id",                   null: false
    t.integer  "school_calendar_id",                null: false
    t.date     "test_date",                         null: false
    t.integer  "test_setting_test_id"
    t.string   "description"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.decimal  "weight"
    t.integer  "classes",              default: [],              array: true
    t.text     "observations"
    t.index ["classroom_id"], name: "index_avaliations_on_classroom_id", using: :btree
    t.index ["discipline_id"], name: "index_avaliations_on_discipline_id", using: :btree
    t.index ["school_calendar_id"], name: "index_avaliations_on_school_calendar_id", using: :btree
    t.index ["test_setting_id"], name: "index_avaliations_on_test_setting_id", using: :btree
    t.index ["test_setting_test_id"], name: "index_avaliations_on_test_setting_test_id", using: :btree
  end

  create_table "avaliations_grades", force: :cascade do |t|
    t.integer  "avaliation_id"
    t.integer  "grade_id"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  create_table "classrooms", force: :cascade do |t|
    t.string   "api_code"
    t.string   "unity_code"
    t.integer  "unity_id"
    t.integer  "year"
    t.string   "description"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.string   "period"
    t.boolean  "post_info",    default: true
    t.datetime "discarded_at"
    t.string   "label_color"
    t.boolean  "can_post",     default: true
    t.integer  "max_students"
    t.index ["api_code"], name: "index_classrooms_on_api_code", unique: true, using: :btree
    t.index ["discarded_at"], name: "index_classrooms_on_discarded_at", using: :btree
    t.index ["unity_id"], name: "index_classrooms_on_unity_id", using: :btree
    t.index ["year", "unity_id"], name: "index_classrooms_on_year_unity_id_and_discarded_at", where: "(discarded_at IS NULL)", using: :btree
  end

  create_table "classrooms_grades", force: :cascade do |t|
    t.integer  "classroom_id"
    t.integer  "grade_id"
    t.integer  "exam_rule_id"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.datetime "discarded_at"
  end

  create_table "complementary_exam_settings", force: :cascade do |t|
    t.string   "description",              null: false
    t.string   "initials",                 null: false
    t.string   "affected_score",           null: false
    t.string   "calculation_type",         null: false
    t.integer  "maximum_score",            null: false
    t.integer  "number_of_decimal_places", null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.integer  "year"
  end

  create_table "complementary_exam_settings_grades", force: :cascade do |t|
    t.integer "grade_id"
    t.integer "complementary_exam_setting_id"
    t.index ["complementary_exam_setting_id"], name: "idx_cesg_complementary_exam_setting_id", using: :btree
    t.index ["grade_id"], name: "idx_cesg_grade_id", using: :btree
  end

  create_table "complementary_exam_students", force: :cascade do |t|
    t.decimal  "score"
    t.integer  "complementary_exam_id", null: false
    t.integer  "student_id",            null: false
    t.datetime "discarded_at"
    t.index ["complementary_exam_id", "student_id"], name: "idx_unique_complementary_exam_students", unique: true, using: :btree
    t.index ["student_id"], name: "index_complementary_exam_students_on_student_id", using: :btree
  end

  create_table "complementary_exams", force: :cascade do |t|
    t.date    "recorded_at",                               null: false
    t.integer "unity_id",                                  null: false
    t.integer "classroom_id",                              null: false
    t.integer "discipline_id",                             null: false
    t.integer "complementary_exam_setting_id",             null: false
    t.integer "step_number",                   default: 0, null: false
    t.index ["classroom_id"], name: "index_complementary_exams_on_classroom_id", using: :btree
    t.index ["complementary_exam_setting_id"], name: "index_complementary_exams_on_complementary_exam_setting_id", using: :btree
    t.index ["discipline_id"], name: "index_complementary_exams_on_discipline_id", using: :btree
    t.index ["unity_id"], name: "index_complementary_exams_on_unity_id", using: :btree
  end

  create_table "conceptual_exam_values", force: :cascade do |t|
    t.integer  "conceptual_exam_id",                  null: false
    t.integer  "discipline_id",                       null: false
    t.decimal  "value"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.boolean  "exempted_discipline", default: false
    t.index ["conceptual_exam_id", "discipline_id"], name: "unique_index_on_conceptual_exam_values", unique: true, using: :btree
    t.index ["discipline_id", "conceptual_exam_id"], name: "idx_conceptual_exam_values_discipline_and_exam_fk", using: :btree
  end

  create_table "conceptual_exams", force: :cascade do |t|
    t.integer  "classroom_id",                 null: false
    t.integer  "student_id",                   null: false
    t.date     "recorded_at",                  null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.integer  "step_number",  default: 0,     null: false
    t.datetime "discarded_at"
    t.boolean  "old_record",   default: false
    t.index ["classroom_id", "student_id", "step_number"], name: "idx_unique_conceptual_exams", unique: true, where: "((discarded_at IS NULL) AND (NOT old_record))", using: :btree
    t.index ["discarded_at"], name: "index_conceptual_exams_on_discarded_at", using: :btree
  end

  create_table "content_records", force: :cascade do |t|
    t.integer  "classroom_id",            null: false
    t.integer  "teacher_id",              null: false
    t.date     "record_date",             null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.string   "origin"
    t.text     "daily_activities_record"
    t.index ["classroom_id"], name: "index_content_records_on_classroom_id", using: :btree
    t.index ["teacher_id"], name: "index_content_records_on_teacher_id", using: :btree
  end

  create_table "content_records_contents", force: :cascade do |t|
    t.integer "content_record_id", null: false
    t.integer "content_id",        null: false
    t.index ["content_id"], name: "index_content_records_contents_on_content_id", using: :btree
    t.index ["content_record_id"], name: "index_content_records_contents_on_content_record_id", using: :btree
  end

  create_table "contents", force: :cascade do |t|
    t.string   "description",     null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.tsvector "document_tokens"
    t.index "description gin_trgm_ops", name: "index_contents_on_description_gin_trgm", using: :gin
    t.index "f_unaccent((description)::text) gin_trgm_ops", name: "contents_description_gin_trgm_idx", using: :gin
    t.index ["document_tokens"], name: "document_tokens_contents_idx", using: :gist
  end

  create_table "contents_content_records", force: :cascade do |t|
    t.integer "content_record_id", null: false
    t.integer "content_id",        null: false
    t.index ["content_id"], name: "index_contents_content_records_on_content_id", using: :btree
    t.index ["content_record_id"], name: "index_contents_content_records_on_content_record_id", using: :btree
  end

  create_table "contents_lesson_plans", force: :cascade do |t|
    t.integer "content_id",     null: false
    t.integer "lesson_plan_id", null: false
    t.integer "position"
    t.index ["content_id"], name: "index_contents_lesson_plans_on_content_id", using: :btree
    t.index ["lesson_plan_id"], name: "index_contents_lesson_plans_on_lesson_plan_id", using: :btree
  end

  create_table "contents_teaching_plans", force: :cascade do |t|
    t.integer "content_id",       null: false
    t.integer "teaching_plan_id", null: false
    t.integer "position"
    t.index ["content_id", "teaching_plan_id"], name: "idx_contents_teaching_plans", unique: true, using: :btree
    t.index ["content_id"], name: "index_contents_teaching_plans_on_content_id", using: :btree
    t.index ["teaching_plan_id"], name: "index_contents_teaching_plans_on_teaching_plan_id", using: :btree
  end

  create_table "courses", force: :cascade do |t|
    t.string   "description"
    t.string   "api_code"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.datetime "discarded_at"
    t.index ["discarded_at"], name: "index_courses_on_discarded_at", using: :btree
  end

  create_table "custom_rounding_table_values", force: :cascade do |t|
    t.integer  "custom_rounding_table_id"
    t.string   "label"
    t.integer  "action"
    t.integer  "exact_decimal_place"
    t.datetime "created_at",               null: false
    t.datetime "updated_at",               null: false
    t.index ["custom_rounding_table_id"], name: "index_custom_rounding_table_values_on_custom_rounding_table_id", using: :btree
  end

  create_table "custom_rounding_tables", force: :cascade do |t|
    t.integer  "year"
    t.string   "name"
    t.datetime "created_at",                                                                                 null: false
    t.datetime "updated_at",                                                                                 null: false
    t.string   "rounded_avaliations", default: ["numerical_exam", "school_term_recovery", "final_recovery"],              array: true
  end

  create_table "custom_rounding_tables_courses", force: :cascade do |t|
    t.integer "custom_rounding_table_id"
    t.integer "course_id"
    t.index ["course_id"], name: "idx_custom_rounding_tables_courses_on_course_id", using: :btree
    t.index ["custom_rounding_table_id"], name: "idx_custom_rounding_tables_courses_on_custom_rounding_table_id", using: :btree
  end

  create_table "custom_rounding_tables_grades", id: false, force: :cascade do |t|
    t.integer "custom_rounding_table_id"
    t.integer "grade_id"
    t.index ["custom_rounding_table_id"], name: "idx_custom_rounding_tables_grades_on_custom_rounding_table_id", using: :btree
    t.index ["grade_id"], name: "idx_custom_rounding_tables_grades_on_grade_id", using: :btree
  end

  create_table "custom_rounding_tables_unities", id: false, force: :cascade do |t|
    t.integer "custom_rounding_table_id"
    t.integer "unity_id"
    t.index ["custom_rounding_table_id"], name: "idx_custom_rounding_tables_unities_on_custom_rounding_table_id", using: :btree
    t.index ["unity_id"], name: "idx_custom_rounding_tables_unities_on_unity_id", using: :btree
  end

  create_table "daily_frequencies", force: :cascade do |t|
    t.integer  "unity_id",           null: false
    t.integer  "classroom_id",       null: false
    t.date     "frequency_date",     null: false
    t.integer  "discipline_id"
    t.integer  "class_number"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.integer  "school_calendar_id", null: false
    t.string   "origin"
    t.integer  "period"
    t.integer  "owner_teacher_id"
    t.index ["classroom_id", "frequency_date", "period", "discipline_id", "class_number"], name: "daily_frequencies_unique_without_null_columns_idx", unique: true, where: "((discipline_id IS NOT NULL) AND (class_number IS NOT NULL))", using: :btree
    t.index ["classroom_id", "frequency_date", "period"], name: "daily_frequencies_unique_with_null_columns_idx", unique: true, where: "((discipline_id IS NULL) AND (class_number IS NULL))", using: :btree
    t.index ["classroom_id"], name: "index_daily_frequencies_on_classroom_id", using: :btree
    t.index ["discipline_id"], name: "index_daily_frequencies_on_discipline_id", using: :btree
    t.index ["unity_id"], name: "index_daily_frequencies_on_unity_id", using: :btree
  end

  create_table "daily_frequency_students", force: :cascade do |t|
    t.integer  "daily_frequency_id",                           null: false
    t.integer  "student_id",                                   null: false
    t.boolean  "present"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.boolean  "active"
    t.integer  "sequence"
    t.datetime "discarded_at"
    t.integer  "type_of_teaching",                 default: 1
    t.integer  "absence_justification_student_id"
    t.index ["absence_justification_student_id"], name: "index_daily_frequency_students_absence_justifications", using: :btree
    t.index ["daily_frequency_id", "student_id"], name: "idx_daily_frequency_students_daily_frequency_id_student_id", unique: true, where: "(discarded_at IS NULL)", using: :btree
    t.index ["daily_frequency_id"], name: "index_daily_frequency_students_on_daily_frequency_id", using: :btree
    t.index ["student_id"], name: "index_daily_frequency_students_on_student_id", using: :btree
  end

  create_table "daily_note_students", force: :cascade do |t|
    t.integer  "daily_note_id",                                           null: false
    t.integer  "student_id",                                              null: false
    t.decimal  "note",             precision: 7, scale: 3
    t.datetime "created_at"
    t.datetime "updated_at"
    t.integer  "transfer_note_id"
    t.boolean  "active",                                   default: true
    t.datetime "discarded_at"
    t.index ["daily_note_id", "student_id"], name: "index_daily_note_students_on_daily_note_id_and_student_id", unique: true, where: "active", using: :btree
    t.index ["daily_note_id"], name: "index_daily_note_students_on_daily_note_id", using: :btree
    t.index ["student_id"], name: "index_daily_note_students_on_student_id", using: :btree
  end

  create_table "daily_notes", force: :cascade do |t|
    t.integer  "avaliation_id", null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["avaliation_id"], name: "index_daily_notes_on_avaliation_id", using: :btree
  end

  create_table "data_exportations", force: :cascade do |t|
    t.string   "backup_type",   null: false
    t.string   "backup_file"
    t.string   "backup_status", null: false
    t.string   "error_message"
    t.datetime "created_at",    null: false
    t.datetime "updated_at",    null: false
  end

  create_table "deficiencies", force: :cascade do |t|
    t.string   "api_code"
    t.string   "name"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.datetime "discarded_at"
    t.boolean  "disconsider_differentiated_exam_rule", default: false, null: false
    t.index ["discarded_at"], name: "index_deficiencies_on_discarded_at", using: :btree
  end

  create_table "deficiency_students", force: :cascade do |t|
    t.integer  "deficiency_id"
    t.integer  "student_id"
    t.integer  "unity_id"
    t.datetime "created_at",    null: false
    t.datetime "updated_at",    null: false
    t.datetime "discarded_at"
    t.index ["deficiency_id"], name: "index_deficiency_students_on_deficiency_id", using: :btree
    t.index ["discarded_at"], name: "index_deficiency_students_on_discarded_at", using: :btree
    t.index ["student_id"], name: "index_deficiency_students_on_student_id", using: :btree
    t.index ["unity_id"], name: "index_deficiency_students_on_unity_id", using: :btree
  end

  create_table "descriptive_exam_students", force: :cascade do |t|
    t.integer  "descriptive_exam_id", null: false
    t.integer  "student_id",          null: false
    t.text     "value",               null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.boolean  "dependence"
    t.datetime "discarded_at"
    t.index ["descriptive_exam_id"], name: "index_descriptive_exam_students_on_descriptive_exam_id", using: :btree
    t.index ["discarded_at"], name: "index_descriptive_exam_students_on_discarded_at", using: :btree
    t.index ["student_id"], name: "index_descriptive_exam_students_on_student_id", using: :btree
  end

  create_table "descriptive_exams", force: :cascade do |t|
    t.integer  "classroom_id",              null: false
    t.integer  "discipline_id"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.string   "opinion_type",              null: false
    t.date     "recorded_at"
    t.integer  "step_number",   default: 0, null: false
    t.index ["classroom_id"], name: "index_descriptive_exams_on_classroom_id", using: :btree
    t.index ["discipline_id"], name: "index_descriptive_exams_on_discipline_id", using: :btree
  end

  create_table "discipline_content_records", force: :cascade do |t|
    t.integer  "discipline_id",                 null: false
    t.integer  "content_record_id",             null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.integer  "class_number",      default: 0
    t.index ["content_record_id"], name: "index_discipline_content_records_on_content_record_id", unique: true, using: :btree
    t.index ["discipline_id"], name: "index_discipline_content_records_on_discipline_id", using: :btree
  end

  create_table "discipline_lesson_plans", force: :cascade do |t|
    t.integer "lesson_plan_id", null: false
    t.integer "discipline_id",  null: false
    t.string  "thematic_unit"
    t.index ["discipline_id"], name: "index_discipline_lesson_plans_on_discipline_id", using: :btree
    t.index ["lesson_plan_id"], name: "index_discipline_lesson_plans_on_lesson_plan_id", unique: true, using: :btree
  end

  create_table "discipline_teaching_plans", force: :cascade do |t|
    t.integer  "teaching_plan_id", null: false
    t.integer  "discipline_id",    null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.string   "thematic_unit"
    t.index ["teaching_plan_id", "discipline_id"], name: "idx_discipline_teaching_plans_on_teaching_plan_and_discipline", unique: true, using: :btree
    t.index ["teaching_plan_id"], name: "index_discipline_teaching_plans_on_teaching_plan_id", unique: true, using: :btree
  end

  create_table "disciplines", force: :cascade do |t|
    t.string   "api_code",                                      null: false
    t.string   "description",       limit: 500,                 null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.integer  "knowledge_area_id"
    t.integer  "sequence"
    t.string   "label_color"
    t.boolean  "grouper",                       default: false
    t.boolean  "descriptor",                    default: false
    t.index ["api_code"], name: "index_disciplines_on_api_code", unique: true, using: :btree
    t.index ["descriptor"], name: "index_disciplines_on_descriptor", using: :btree
    t.index ["grouper"], name: "index_disciplines_on_grouper", using: :btree
    t.index ["knowledge_area_id"], name: "index_disciplines_on_knowledge_area_id", using: :btree
  end

  create_table "entities", force: :cascade do |t|
    t.string   "name"
    t.string   "domain"
    t.hstore   "config"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.boolean  "disabled",      default: false
    t.boolean  "disabled_sync", default: false
    t.index ["domain"], name: "index_entities_on_domain", unique: true, using: :btree
  end

  create_table "entity_configurations", force: :cascade do |t|
    t.string   "entity_name"
    t.string   "cnpj"
    t.string   "organ_name"
    t.string   "phone"
    t.string   "website"
    t.string   "email"
    t.string   "logo"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  create_table "exam_rules", force: :cascade do |t|
    t.string   "api_code"
    t.string   "score_type"
    t.string   "frequency_type"
    t.string   "opinion_type"
    t.string   "rounding_table_api_code"
    t.integer  "rounding_table_id"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.integer  "recovery_type"
    t.decimal  "parallel_recovery_average"
    t.integer  "final_recovery_maximum_score",                  null: false
    t.integer  "rounding_table_concept_id"
    t.string   "rounding_table_concept_api_code"
    t.integer  "differentiated_exam_rule_id"
    t.string   "differentiated_exam_rule_api_code"
    t.integer  "parallel_exams_calculation_type",   default: 1, null: false
    t.index ["rounding_table_id"], name: "index_exam_rules_on_rounding_table_id", using: :btree
  end

  create_table "final_recovery_diary_records", force: :cascade do |t|
    t.integer "recovery_diary_record_id", null: false
    t.integer "school_calendar_id",       null: false
    t.index ["recovery_diary_record_id", "school_calendar_id"], name: "index_on_recovery_diary_record_id_and_school_calendar_id", unique: true, using: :btree
    t.index ["school_calendar_id"], name: "index_final_recovery_diary_records_on_school_calendar_id", using: :btree
  end

  create_table "general_configurations", force: :cascade do |t|
    t.string   "security_level",                                                default: "basic",            null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.string   "backup_file"
    t.string   "backup_status"
    t.integer  "employees_default_role_id"
    t.string   "error_message"
    t.string   "allows_after_sales_relationship",                               default: "allows"
    t.boolean  "display_header_on_all_reports_pages",                           default: false
    t.integer  "max_descriptive_exam_character_count"
    t.string   "copyright_name"
    t.string   "support_url"
    t.boolean  "show_school_term_recovery_in_exam_record_report",               default: false
    t.boolean  "display_daily_activies_log",                                    default: true
    t.boolean  "show_daily_activities_in_knowledge_area_content_record_report", default: false
    t.boolean  "notify_consecutive_or_alternate_absences",                      default: false
    t.integer  "max_consecutive_absence_days"
    t.integer  "max_alternate_absence_days"
    t.integer  "days_to_consider_alternate_absences"
    t.boolean  "create_users_for_students_when_synchronize",                    default: false
    t.boolean  "grouped_teacher_profile",                                       default: false,              null: false
    t.boolean  "allows_copy_lesson_plans_to_other_grades",                      default: false
    t.boolean  "type_of_teaching",                                              default: false
    t.integer  "types_of_teaching",                                             default: [1],                             array: true
    t.integer  "days_to_expire_password",                                       default: 0
    t.integer  "days_to_disable_access",                                        default: 0
    t.boolean  "show_inactive_enrollments",                                     default: false
    t.boolean  "show_percentage_on_attendance_record_report",                   default: false
    t.string   "require_daily_activities_record",                               default: "does_not_require"
    t.boolean  "allow_class_number_on_content_records",                         default: false
    t.boolean  "remove_lesson_plan_objectives",                                 default: false
    t.boolean  "do_not_send_justified_absence",                                 default: false
    t.boolean  "show_experience_fields",                                        default: false
    t.boolean  "allows_copy_experience_fields_in_lesson_plans",                 default: false
    t.boolean  "group_children_education",                                      default: false
    t.index ["security_level"], name: "index_general_configurations_on_security_level", using: :btree
  end

  create_table "grades", force: :cascade do |t|
    t.string   "description"
    t.string   "api_code"
    t.integer  "course_id"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.datetime "discarded_at"
    t.index ["course_id"], name: "index_grades_on_course_id", using: :btree
    t.index ["discarded_at"], name: "index_grades_on_discarded_at", using: :btree
  end

  create_table "ieducar_api_configurations", force: :cascade do |t|
    t.string   "url",                null: false
    t.string   "token",              null: false
    t.string   "secret_token",       null: false
    t.string   "unity_code",         null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.datetime "synchronized_at"
    t.string   "api_security_token"
  end

  create_table "ieducar_api_exam_postings", force: :cascade do |t|
    t.integer  "ieducar_api_configuration_id"
    t.string   "post_type"
    t.string   "status"
    t.integer  "author_id"
    t.integer  "school_calendar_step_id"
    t.text     "message"
    t.text     "error_message"
    t.boolean  "notified",                          default: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.string   "warning_message",                   default: [],    array: true
    t.integer  "school_calendar_classroom_step_id"
    t.string   "full_error_message"
    t.integer  "teacher_id"
    t.index ["author_id"], name: "index_ieducar_api_exam_postings_on_author_id", using: :btree
    t.index ["ieducar_api_configuration_id"], name: "index_ieducar_api_exam_postings_on_ieducar_api_configuration_id", using: :btree
    t.index ["school_calendar_classroom_step_id"], name: "index_classroom_step_on_api", using: :btree
    t.index ["school_calendar_step_id"], name: "index_ieducar_api_exam_postings_on_school_calendar_step_id", using: :btree
    t.index ["teacher_id"], name: "index_ieducar_api_exam_postings_on_teacher_id", using: :btree
  end

  create_table "ieducar_api_synchronizations", force: :cascade do |t|
    t.integer  "ieducar_api_configuration_id"
    t.string   "status"
    t.integer  "author_id"
    t.text     "error_message"
    t.boolean  "notified",                     default: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.string   "job_id"
    t.string   "full_error_message"
    t.boolean  "full_synchronization"
    t.index ["author_id"], name: "index_ieducar_api_synchronizations_on_author_id", using: :btree
    t.index ["ieducar_api_configuration_id", "status"], name: "ieducar_api_synchronizations_unique_index", unique: true, where: "((status)::text = 'started'::text)", using: :btree
    t.index ["ieducar_api_configuration_id"], name: "api_config_idx_on_ias", using: :btree
  end

  create_table "infrequency_trackings", force: :cascade do |t|
    t.integer  "student_id"
    t.integer  "classroom_id"
    t.date     "notification_date", null: false
    t.json     "notification_data", null: false
    t.string   "notification_type", null: false
    t.datetime "created_at",        null: false
    t.datetime "updated_at",        null: false
    t.index ["classroom_id"], name: "index_infrequency_trackings_on_classroom_id", using: :btree
    t.index ["student_id"], name: "index_infrequency_trackings_on_student_id", using: :btree
  end

  create_table "knowledge_area_content_records", force: :cascade do |t|
    t.integer  "content_record_id", null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.string   "experience_fields"
    t.index ["content_record_id"], name: "index_knowledge_area_content_records_on_content_record_id", unique: true, using: :btree
  end

  create_table "knowledge_area_content_records_areas", force: :cascade do |t|
    t.integer "knowledge_area_content_record_id", null: false
    t.integer "knowledge_area_id",                null: false
    t.index ["knowledge_area_content_record_id"], name: "content_record_on_knowledge_area_content_records_areas_idx", using: :btree
    t.index ["knowledge_area_id"], name: "knowledge_area_on_knowledge_area_content_records_areas_idx", using: :btree
  end

  create_table "knowledge_area_lesson_plan_knowledge_areas", force: :cascade do |t|
    t.integer "knowledge_area_lesson_plan_id", null: false
    t.integer "knowledge_area_id",             null: false
    t.index ["knowledge_area_lesson_plan_id", "knowledge_area_id"], name: "index_knowledge_areas_on_lesson_plan_id_and_knowledge_area_id", unique: true, using: :btree
  end

  create_table "knowledge_area_lesson_plans", force: :cascade do |t|
    t.integer "lesson_plan_id",    null: false
    t.string  "experience_fields"
    t.index ["lesson_plan_id"], name: "index_knowledge_area_lesson_plans_on_lesson_plan_id", unique: true, using: :btree
  end

  create_table "knowledge_area_teaching_plan_knowledge_areas", force: :cascade do |t|
    t.integer  "knowledge_area_teaching_plan_id", null: false
    t.integer  "knowledge_area_id",               null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["knowledge_area_teaching_plan_id", "knowledge_area_id"], name: "idx_ka_tp_ka_on_k_area_teaching_plan_id_and_knowledge_area_id", unique: true, using: :btree
  end

  create_table "knowledge_area_teaching_plans", force: :cascade do |t|
    t.integer  "teaching_plan_id",  null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.string   "experience_fields"
  end

  create_table "knowledge_areas", force: :cascade do |t|
    t.string   "description"
    t.string   "api_code"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.integer  "sequence"
    t.datetime "discarded_at"
    t.boolean  "group_descriptors", default: false
    t.index ["discarded_at"], name: "index_knowledge_areas_on_discarded_at", using: :btree
    t.index ["group_descriptors"], name: "index_knowledge_areas_on_group_descriptors", using: :btree
  end

  create_table "labels", force: :cascade do |t|
    t.string   "name"
    t.string   "labelable_type"
    t.integer  "labelable_id"
    t.datetime "created_at",     null: false
    t.datetime "updated_at",     null: false
    t.index ["labelable_type", "labelable_id"], name: "index_labels_on_labelable_type_and_labelable_id", using: :btree
  end

  create_table "learning_objectives_and_skills", force: :cascade do |t|
    t.string   "code",                limit: 50,              null: false
    t.text     "description",                                 null: false
    t.string   "step",                                        null: false
    t.string   "field_of_experience"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.string   "thematic_unit"
    t.string   "discipline"
    t.string   "grades",                         default: [],              array: true
  end

  create_table "lesson_plan_attachments", force: :cascade do |t|
    t.integer  "lesson_plan_id"
    t.datetime "created_at",                     null: false
    t.datetime "updated_at",                     null: false
    t.string   "attachment_file_name"
    t.string   "attachment_content_type"
    t.integer  "attachment_file_size"
    t.datetime "attachment_updated_at"
    t.string   "attachment_file_name_with_hash"
    t.string   "attachment"
    t.index ["lesson_plan_id"], name: "index_lesson_plan_attachments_on_lesson_plan_id", using: :btree
  end

  create_table "lesson_plans", force: :cascade do |t|
    t.integer  "classroom_id",       null: false
    t.integer  "school_calendar_id", null: false
    t.date     "start_at",           null: false
    t.text     "activities"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.text     "old_contents"
    t.text     "resources"
    t.text     "evaluation"
    t.text     "bibliography"
    t.text     "opinion"
    t.date     "end_at",             null: false
    t.integer  "teacher_id"
    t.boolean  "validated"
    t.index ["classroom_id"], name: "index_lesson_plans_on_classroom_id", using: :btree
    t.index ["school_calendar_id"], name: "index_lesson_plans_on_school_calendar_id", using: :btree
  end

  create_table "lessons_board_lesson_weekdays", force: :cascade do |t|
    t.integer  "lessons_board_lesson_id"
    t.string   "weekday",                         null: false
    t.integer  "teacher_discipline_classroom_id"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.datetime "discarded_at"
    t.index ["lessons_board_lesson_id"], name: "index_lessons_board_lesson_weekdays_on_lessons_board_lesson_id", using: :btree
  end

  create_table "lessons_board_lessons", force: :cascade do |t|
    t.integer  "lessons_board_id"
    t.string   "lesson_number"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.datetime "discarded_at"
    t.index ["lessons_board_id"], name: "index_lessons_board_lessons_on_lessons_board_id", using: :btree
  end

  create_table "lessons_boards", force: :cascade do |t|
    t.integer  "period"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.datetime "discarded_at"
    t.integer  "classrooms_grade_id"
  end

  create_table "maintenance_adjustments", force: :cascade do |t|
    t.integer  "year"
    t.string   "kind"
    t.text     "observations"
    t.string   "status"
    t.datetime "created_at",   null: false
    t.datetime "updated_at",   null: false
  end

  create_table "maintenance_adjustments_unities", id: false, force: :cascade do |t|
    t.integer "maintenance_adjustment_id"
    t.integer "unity_id"
    t.index ["maintenance_adjustment_id"], name: "idx_maintenance_adjustments_unities_on_maintenance_adjust_id", using: :btree
    t.index ["unity_id"], name: "idx_maintenance_adjustments_unities_on_unity_id", using: :btree
  end

  create_table "notices", force: :cascade do |t|
    t.string   "kind"
    t.text     "text"
    t.string   "noticeable_type"
    t.integer  "noticeable_id"
    t.datetime "created_at",      null: false
    t.datetime "updated_at",      null: false
    t.index ["noticeable_type", "noticeable_id"], name: "index_notices_on_noticeable_type_and_noticeable_id", using: :btree
  end

  create_table "objectives", force: :cascade do |t|
    t.text     "description", null: false
    t.datetime "created_at",  null: false
    t.datetime "updated_at",  null: false
  end

  create_table "objectives_lesson_plans", force: :cascade do |t|
    t.integer  "objective_id",   null: false
    t.integer  "lesson_plan_id", null: false
    t.datetime "created_at",     null: false
    t.datetime "updated_at",     null: false
    t.integer  "position"
  end

  create_table "objectives_teaching_plans", force: :cascade do |t|
    t.integer  "objective_id",     null: false
    t.integer  "teaching_plan_id", null: false
    t.datetime "created_at",       null: false
    t.datetime "updated_at",       null: false
    t.integer  "position"
    t.index ["objective_id", "teaching_plan_id"], name: "idx_objectives_teaching_plans", unique: true, using: :btree
  end

  create_table "observation_diary_record_attachments", force: :cascade do |t|
    t.integer  "observation_diary_record_id",    null: false
    t.string   "attachment"
    t.string   "attachment_file_name"
    t.string   "attachment_content_type"
    t.integer  "attachment_file_size"
    t.datetime "attachment_updated_at"
    t.string   "attachment_file_name_with_hash"
    t.datetime "created_at",                     null: false
    t.datetime "updated_at",                     null: false
    t.index ["observation_diary_record_id"], name: "index_attachments_on_observation_diary_record_id", using: :btree
  end

  create_table "observation_diary_record_note_students", force: :cascade do |t|
    t.integer  "observation_diary_record_note_id", null: false
    t.integer  "student_id",                       null: false
    t.datetime "created_at",                       null: false
    t.datetime "updated_at",                       null: false
    t.datetime "discarded_at"
    t.index ["discarded_at"], name: "index_observation_diary_record_note_students_on_discarded_at", using: :btree
    t.index ["observation_diary_record_note_id", "student_id", "discarded_at"], name: "observation_diary_record_note_students_idx", unique: true, where: "(discarded_at IS NULL)", using: :btree
    t.index ["observation_diary_record_note_id"], name: "idx_observdiaryrecordnotestudents_on_observationdiaryrecordnote", using: :btree
    t.index ["student_id"], name: "index_observation_diary_record_note_students_on_student_id", using: :btree
  end

  create_table "observation_diary_record_notes", force: :cascade do |t|
    t.integer  "observation_diary_record_id", null: false
    t.text     "description",                 null: false
    t.datetime "created_at",                  null: false
    t.datetime "updated_at",                  null: false
    t.datetime "discarded_at"
    t.index ["discarded_at"], name: "index_observation_diary_record_notes_on_discarded_at", using: :btree
    t.index ["observation_diary_record_id"], name: "idx_observation_diary_record_notes_on_observation_diary_record", using: :btree
  end

  create_table "observation_diary_records", force: :cascade do |t|
    t.integer  "school_calendar_id", null: false
    t.integer  "teacher_id",         null: false
    t.integer  "classroom_id",       null: false
    t.integer  "discipline_id"
    t.date     "date",               null: false
    t.datetime "created_at",         null: false
    t.datetime "updated_at",         null: false
    t.datetime "discarded_at"
    t.index ["classroom_id"], name: "index_observation_diary_records_on_classroom_id", using: :btree
    t.index ["discarded_at"], name: "index_observation_diary_records_on_discarded_at", using: :btree
    t.index ["discipline_id"], name: "index_observation_diary_records_on_discipline_id", using: :btree
    t.index ["school_calendar_id", "teacher_id", "classroom_id", "discipline_id", "date"], name: "idx_obs_diary_on_school_calen_teacher_classroom_discip_and_date", unique: true, using: :btree
    t.index ["teacher_id"], name: "index_observation_diary_records_on_teacher_id", using: :btree
  end

  create_table "pghero_query_stats", force: :cascade do |t|
    t.text     "database"
    t.text     "user"
    t.text     "query"
    t.bigint   "query_hash"
    t.float    "total_time"
    t.bigint   "calls"
    t.datetime "captured_at"
    t.index ["database", "captured_at"], name: "index_pghero_query_stats_on_database_and_captured_at", using: :btree
  end

  create_table "profiles", force: :cascade do |t|
    t.string   "role"
    t.boolean  "manage_users",    default: false
    t.boolean  "manage_profiles", default: false
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  create_table "recovery_diary_record_students", force: :cascade do |t|
    t.decimal  "score"
    t.integer  "recovery_diary_record_id", null: false
    t.integer  "student_id",               null: false
    t.datetime "discarded_at"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["recovery_diary_record_id", "student_id", "discarded_at"], name: "index_unique_on_recovery_diary_record_students", unique: true, using: :btree
    t.index ["student_id"], name: "index_recovery_diary_record_students_on_student_id", using: :btree
  end

  create_table "recovery_diary_records", force: :cascade do |t|
    t.date    "recorded_at",   null: false
    t.integer "unity_id",      null: false
    t.integer "classroom_id",  null: false
    t.integer "discipline_id", null: false
    t.index ["classroom_id"], name: "index_recovery_diary_records_on_classroom_id", using: :btree
    t.index ["discipline_id"], name: "index_recovery_diary_records_on_discipline_id", using: :btree
    t.index ["unity_id", "classroom_id", "discipline_id"], name: "idx_unity_id_and_classroom_id_and_discipline_id", using: :btree
  end

  create_table "recovery_exam_rules", force: :cascade do |t|
    t.string   "api_code",                   null: false
    t.string   "description",                null: false
    t.integer  "exam_rule_id",               null: false
    t.integer  "steps",         default: [],              array: true
    t.decimal  "average",                    null: false
    t.decimal  "maximum_score",              null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.datetime "discarded_at"
    t.index ["api_code"], name: "index_recovery_exam_rules_on_api_code", using: :btree
    t.index ["discarded_at"], name: "index_recovery_exam_rules_on_discarded_at", using: :btree
    t.index ["exam_rule_id"], name: "index_recovery_exam_rules_on_exam_rule_id", using: :btree
  end

  create_table "role_permissions", force: :cascade do |t|
    t.integer  "role_id",    null: false
    t.string   "feature",    null: false
    t.string   "permission", null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["role_id", "feature"], name: "index_role_permissions_on_role_id_and_feature", unique: true, using: :btree
  end

  create_table "roles", force: :cascade do |t|
    t.integer  "author_id",    null: false
    t.string   "name",         null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.string   "access_level"
    t.index ["author_id"], name: "index_roles_on_author_id", using: :btree
    t.index ["name"], name: "index_roles_on_name", unique: true, using: :btree
  end

  create_table "rounding_table_values", force: :cascade do |t|
    t.string   "rounding_table_api_code"
    t.string   "label"
    t.string   "description"
    t.decimal  "value"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.integer  "rounding_table_id"
    t.integer  "action"
    t.integer  "exact_decimal_place"
    t.index ["rounding_table_id"], name: "index_rounding_table_values_on_rounding_table_id", using: :btree
  end

  create_table "rounding_tables", force: :cascade do |t|
    t.string   "api_code"
    t.string   "name"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  create_table "school_calendar_classroom_steps", force: :cascade do |t|
    t.integer  "school_calendar_classroom_id"
    t.date     "start_at"
    t.date     "end_at"
    t.date     "start_date_for_posting"
    t.date     "end_date_for_posting"
    t.datetime "created_at",                               null: false
    t.datetime "updated_at",                               null: false
    t.integer  "step_number",                  default: 0, null: false
    t.index ["school_calendar_classroom_id"], name: "index_school_calendar_classroom", using: :btree
  end

  create_table "school_calendar_classrooms", force: :cascade do |t|
    t.integer  "school_calendar_id"
    t.integer  "classroom_id",          null: false
    t.datetime "created_at",            null: false
    t.datetime "updated_at",            null: false
    t.string   "step_type_description"
    t.index ["classroom_id"], name: "index_school_calendar_classrooms_on_classroom_id", using: :btree
    t.index ["school_calendar_id"], name: "index_school_calendar_classrooms_on_school_calendar_id", using: :btree
  end

  create_table "school_calendar_discipline_grades", force: :cascade do |t|
    t.integer  "school_calendar_id"
    t.integer  "discipline_id"
    t.integer  "grade_id"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.string   "steps"
  end

  create_table "school_calendar_event_batches", force: :cascade do |t|
    t.integer  "year",                                                                   null: false
    t.string   "description",                                                            null: false
    t.string   "periods",                            default: ["1", "2", "3", "4", "5"],              array: true
    t.date     "start_date",                                                             null: false
    t.date     "end_date",                                                               null: false
    t.string   "event_type",                                                             null: false
    t.string   "legend",                   limit: 1
    t.boolean  "show_in_frequency_record",           default: false
    t.string   "batch_status",                                                           null: false
    t.string   "error_message"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  create_table "school_calendar_events", force: :cascade do |t|
    t.integer  "school_calendar_id",                                                     null: false
    t.string   "description",                                                            null: false
    t.date     "start_date",                                                             null: false
    t.string   "event_type",                                                             null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.string   "coverage",                           default: "by_unity",                null: false
    t.integer  "grade_id"
    t.integer  "classroom_id"
    t.string   "periods",                            default: ["1", "2", "3", "4", "5"],              array: true
    t.string   "legend",                   limit: 1
    t.integer  "discipline_id"
    t.date     "end_date"
    t.integer  "course_id"
    t.boolean  "show_in_frequency_record",           default: false
    t.integer  "batch_id"
    t.index ["course_id"], name: "index_school_calendar_events_on_course_id", using: :btree
    t.index ["school_calendar_id"], name: "index_school_calendar_events_on_school_calendar_id", using: :btree
  end

  create_table "school_calendar_steps", force: :cascade do |t|
    t.integer  "school_calendar_id",                 null: false
    t.date     "start_at",                           null: false
    t.date     "end_at",                             null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.date     "start_date_for_posting"
    t.date     "end_date_for_posting"
    t.integer  "step_number",            default: 0, null: false
    t.index ["school_calendar_id"], name: "index_school_calendar_steps_on_school_calendar_id", using: :btree
  end

  create_table "school_calendars", force: :cascade do |t|
    t.integer  "year",                                  null: false
    t.integer  "number_of_classes",                     null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.integer  "unity_id"
    t.string   "step_type_description"
    t.boolean  "opened_year",           default: false, null: false
    t.index ["unity_id"], name: "index_school_calendars_on_unity_id", using: :btree
    t.index ["year", "unity_id"], name: "index_school_calendars_on_year_and_unity_id", unique: true, using: :btree
  end

  create_table "school_term_recovery_diary_records", force: :cascade do |t|
    t.integer  "recovery_diary_record_id",             null: false
    t.date     "recorded_at"
    t.integer  "step_number",              default: 0, null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["recovery_diary_record_id"], name: "idx_school_term_recov_diary_records_on_recovery_diary_record_id", using: :btree
  end

  create_table "school_term_type_steps", force: :cascade do |t|
    t.integer  "school_term_type_id", null: false
    t.integer  "step_number"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.datetime "discarded_at"
    t.index ["school_term_type_id"], name: "index_school_term_type_steps_on_school_term_type_id", using: :btree
  end

  create_table "school_term_types", force: :cascade do |t|
    t.string   "description",  null: false
    t.integer  "steps_number", null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["description"], name: "index_school_term_types_on_description", unique: true, using: :btree
  end

  create_table "specific_steps", force: :cascade do |t|
    t.integer  "classroom_id"
    t.integer  "discipline_id"
    t.string   "used_steps"
    t.datetime "created_at",    null: false
    t.datetime "updated_at",    null: false
    t.datetime "discarded_at"
    t.index ["classroom_id"], name: "index_specific_steps_on_classroom_id", using: :btree
    t.index ["discarded_at"], name: "index_specific_steps_on_discarded_at", using: :btree
    t.index ["discipline_id"], name: "index_specific_steps_on_discipline_id", using: :btree
  end

  create_table "student_enrollment_classrooms", force: :cascade do |t|
    t.string   "api_code"
    t.integer  "student_enrollment_id"
    t.string   "classroom_code"
    t.string   "joined_at"
    t.string   "left_at"
    t.string   "changed_at"
    t.integer  "sequence"
    t.boolean  "show_as_inactive_when_not_in_date"
    t.integer  "period"
    t.datetime "discarded_at"
    t.integer  "index"
    t.integer  "classrooms_grade_id"
    t.integer  "type_of_teaching",                  default: 1
    t.index ["discarded_at"], name: "index_student_enrollment_classrooms_on_discarded_at", using: :btree
    t.index ["student_enrollment_id"], name: "index_student_enrollment_classrooms_on_student_enrollment_id", using: :btree
  end

  create_table "student_enrollment_dependences", force: :cascade do |t|
    t.integer  "student_enrollment_id"
    t.string   "student_enrollment_code"
    t.integer  "discipline_id"
    t.string   "discipline_code"
    t.datetime "discarded_at"
    t.index ["discarded_at"], name: "index_student_enrollment_dependences_on_discarded_at", using: :btree
  end

  create_table "student_enrollment_exempted_disciplines", force: :cascade do |t|
    t.integer  "student_enrollment_id"
    t.integer  "discipline_id"
    t.string   "steps"
    t.datetime "created_at",            null: false
    t.datetime "updated_at",            null: false
    t.datetime "discarded_at"
    t.index ["discarded_at"], name: "index_student_enrollment_exempted_disciplines_on_discarded_at", using: :btree
    t.index ["discipline_id"], name: "idx_exempted_disciplines_discipline_id", using: :btree
    t.index ["student_enrollment_id", "discipline_id"], name: "idx_unique_student_enrollment_exempted_disciplines", unique: true, using: :btree
  end

  create_table "student_enrollments", force: :cascade do |t|
    t.string   "api_code"
    t.integer  "student_id"
    t.string   "student_code"
    t.string   "changed_at"
    t.integer  "status"
    t.integer  "active"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.datetime "discarded_at"
    t.index ["discarded_at"], name: "index_student_enrollments_on_discarded_at", using: :btree
    t.index ["student_id"], name: "index_student_enrollments_on_student_id", using: :btree
  end

  create_table "student_unification_students", force: :cascade do |t|
    t.integer  "student_unification_id"
    t.integer  "student_id"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  create_table "student_unifications", force: :cascade do |t|
    t.integer  "student_id"
    t.datetime "unified_at"
    t.boolean  "active"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.integer  "api_code"
  end

  create_table "students", force: :cascade do |t|
    t.string   "api_code"
    t.string   "name"
    t.boolean  "api",                           default: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.date     "birth_date"
    t.string   "avatar_url"
    t.boolean  "uses_differentiated_exam_rule", default: false, null: false
    t.string   "social_name"
    t.datetime "discarded_at"
    t.tsvector "name_tokens"
    t.index ["api_code"], name: "index_students_on_api_code", unique: true, using: :btree
    t.index ["discarded_at"], name: "index_students_on_discarded_at", using: :btree
    t.index ["name_tokens"], name: "name_tokens_students_idx", using: :gist
  end

  create_table "students_users", id: false, force: :cascade do |t|
    t.integer "student_id", null: false
    t.integer "user_id",    null: false
    t.index ["student_id", "user_id"], name: "index_students_users_on_student_id_and_user_id", unique: true, using: :btree
  end

  create_table "system_notification_targets", force: :cascade do |t|
    t.integer  "system_notification_id",                 null: false
    t.integer  "user_id",                                null: false
    t.boolean  "read",                   default: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["system_notification_id"], name: "index_system_notification_targets_on_system_notification_id", using: :btree
    t.index ["user_id"], name: "index_system_notification_targets_on_user_id", using: :btree
  end

  create_table "system_notifications", force: :cascade do |t|
    t.integer  "source_id"
    t.string   "source_type"
    t.string   "title",                       null: false
    t.text     "description",                 null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.boolean  "generic",     default: false
    t.index ["created_at"], name: "index_system_notifications_on_created_at", using: :btree
    t.index ["source_id", "source_type"], name: "index_system_notifications_on_source_id_and_source_type", using: :btree
  end

  create_table "teacher_discipline_classrooms", force: :cascade do |t|
    t.integer  "teacher_id",                                 null: false
    t.integer  "discipline_id"
    t.integer  "classroom_id"
    t.string   "teacher_api_code",                           null: false
    t.string   "discipline_api_code",                        null: false
    t.string   "classroom_api_code",                         null: false
    t.integer  "year",                                       null: false
    t.boolean  "active",                      default: true
    t.datetime "created_at"
    t.datetime "updated_at"
    t.integer  "allow_absence_by_discipline"
    t.string   "api_code"
    t.string   "changed_at"
    t.string   "score_type"
    t.integer  "period"
    t.datetime "discarded_at"
    t.integer  "grade_id"
    t.index ["active", "discarded_at"], name: "index_teacher_discipline_classrooms_on_active_and_discarded_at", using: :btree
    t.index ["api_code", "teacher_id", "classroom_id", "discipline_id", "year", "grade_id"], name: "idx_unique_not_discarded_teacher_discipline_classrooms", unique: true, using: :btree
    t.index ["classroom_id"], name: "index_teacher_discipline_classrooms_on_classroom_id", using: :btree
    t.index ["discarded_at"], name: "index_teacher_discipline_classrooms_on_discarded_at", using: :btree
    t.index ["discipline_id", "classroom_id", "teacher_id"], name: "idx_teacher_discipline_classrooms_all_fks", using: :btree
    t.index ["discipline_id", "teacher_id"], name: "idx_teacher_discipline_classrooms_two_fks", using: :btree
    t.index ["grade_id"], name: "index_teacher_discipline_classrooms_on_grade_id", using: :btree
    t.index ["teacher_id"], name: "index_teacher_discipline_classrooms_on_teacher_id", using: :btree
  end

  create_table "teacher_unification_teachers", force: :cascade do |t|
    t.integer  "teacher_unification_id"
    t.integer  "teacher_id"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  create_table "teacher_unifications", force: :cascade do |t|
    t.integer  "teacher_id"
    t.datetime "unified_at"
    t.boolean  "active"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  create_table "teachers", force: :cascade do |t|
    t.string   "api_code",                    null: false
    t.string   "name",                        null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.boolean  "active",       default: true, null: false
    t.datetime "discarded_at"
    t.index ["api_code"], name: "index_teachers_on_api_code", using: :btree
    t.index ["discarded_at"], name: "index_teachers_on_discarded_at", using: :btree
  end

  create_table "teaching_plan_attachments", force: :cascade do |t|
    t.integer  "teaching_plan_id"
    t.datetime "created_at",                     null: false
    t.datetime "updated_at",                     null: false
    t.string   "attachment_file_name"
    t.string   "attachment_content_type"
    t.integer  "attachment_file_size"
    t.datetime "attachment_updated_at"
    t.string   "attachment_file_name_with_hash"
    t.string   "attachment"
    t.index ["teaching_plan_id"], name: "index_teaching_plan_attachments_on_teaching_plan_id", using: :btree
  end

  create_table "teaching_plans", force: :cascade do |t|
    t.integer  "year",                     null: false
    t.integer  "unity_id",                 null: false
    t.integer  "grade_id",                 null: false
    t.text     "old_contents"
    t.text     "methodology"
    t.text     "evaluation"
    t.text     "references"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.integer  "teacher_id"
    t.integer  "school_term_type_id"
    t.integer  "school_term_type_step_id"
    t.text     "opinion"
    t.boolean  "validated"
    t.index ["grade_id"], name: "index_teaching_plans_on_grade_id", using: :btree
    t.index ["school_term_type_id"], name: "index_teaching_plans_on_school_term_type_id", using: :btree
    t.index ["school_term_type_step_id"], name: "index_teaching_plans_on_school_term_type_step_id", using: :btree
    t.index ["teacher_id"], name: "index_teaching_plans_on_teacher_id", using: :btree
    t.index ["unity_id"], name: "index_teaching_plans_on_unity_id", using: :btree
  end

  create_table "terms_dictionaries", force: :cascade do |t|
    t.string   "presence_identifier_character", null: false
    t.datetime "created_at",                    null: false
    t.datetime "updated_at",                    null: false
  end

  create_table "test_setting_tests", force: :cascade do |t|
    t.integer  "test_setting_id",                 null: false
    t.string   "description",                     null: false
    t.decimal  "weight",                          null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.boolean  "allow_break_up",  default: false
    t.index ["test_setting_id"], name: "index_test_setting_tests_on_test_setting_id", using: :btree
  end

  create_table "test_settings", force: :cascade do |t|
    t.integer  "year",                                  null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.integer  "maximum_score",            default: 10
    t.integer  "number_of_decimal_places", default: 2
    t.string   "exam_setting_type",                     null: false
    t.string   "average_calculation_type"
    t.integer  "unities",                  default: [],              array: true
    t.integer  "grades",                   default: [],              array: true
    t.integer  "default_division_weight",  default: 1
    t.integer  "school_term_type_step_id"
    t.integer  "minimum_score",            default: 0,  null: false
    t.index ["school_term_type_step_id"], name: "index_test_settings_on_school_term_type_step_id", using: :btree
    t.index ["year", "unities", "grades"], name: "index_test_settings_on_year_and_unities_and_grades", unique: true, where: "(unities <> '{}'::integer[])", using: :btree
  end

  create_table "transfer_notes", force: :cascade do |t|
    t.integer  "classroom_id",              null: false
    t.integer  "discipline_id",             null: false
    t.date     "transfer_date",             null: false
    t.integer  "student_id",                null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.integer  "teacher_id"
    t.date     "recorded_at"
    t.integer  "step_number",   default: 0, null: false
    t.datetime "discarded_at"
    t.index ["classroom_id"], name: "index_transfer_notes_on_classroom_id", using: :btree
    t.index ["discipline_id"], name: "index_transfer_notes_on_discipline_id", using: :btree
    t.index ["student_id"], name: "index_transfer_notes_on_student_id", using: :btree
  end

  create_table "translations", force: :cascade do |t|
    t.string   "key",         null: false
    t.string   "label",       null: false
    t.string   "translation"
    t.string   "group",       null: false
    t.string   "subgroup",    null: false
    t.string   "hint"
    t.integer  "order",       null: false
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  create_table "unique_daily_frequency_students", force: :cascade do |t|
    t.integer  "student_id"
    t.integer  "classroom_id"
    t.date     "frequency_date",                 null: false
    t.boolean  "present",        default: false, null: false
    t.text     "absences_by",    default: [],                 array: true
    t.datetime "created_at",                     null: false
    t.datetime "updated_at",                     null: false
    t.index ["classroom_id"], name: "index_unique_daily_frequency_students_on_classroom_id", using: :btree
    t.index ["student_id", "classroom_id", "frequency_date"], name: "idx_unique_daily_frequency_students", unique: true, using: :btree
    t.index ["student_id"], name: "index_unique_daily_frequency_students_on_student_id", using: :btree
  end

  create_table "unities", force: :cascade do |t|
    t.string   "name",                                          null: false
    t.string   "phone"
    t.string   "email"
    t.string   "responsible"
    t.string   "api_code"
    t.integer  "author_id",                                     null: false
    t.datetime "discarded_at"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.string   "unit_type",                                     null: false
    t.boolean  "api",                           default: false
    t.boolean  "uses_differentiated_exam_rule", default: false
    t.boolean  "active",                        default: true
    t.index ["author_id"], name: "index_unities_on_author_id", using: :btree
    t.index ["discarded_at"], name: "index_unities_on_discarded_at", using: :btree
    t.index ["name"], name: "index_unities_on_name", using: :btree
  end

  create_table "unity_equipments", force: :cascade do |t|
    t.integer "unity_id",       null: false
    t.string  "code",           null: false
    t.integer "biometric_type", null: false
    t.index ["unity_id"], name: "index_unity_equipments_on_unity_id", using: :btree
  end

  create_table "unity_school_days", force: :cascade do |t|
    t.integer "unity_id",   null: false
    t.date    "school_day", null: false
    t.index ["unity_id"], name: "index_unity_school_days_on_unity_id", using: :btree
  end

  create_table "user_logins", force: :cascade do |t|
    t.integer  "user_id",    null: false
    t.string   "sign_in_ip", null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["user_id"], name: "index_user_logins_on_user_id", using: :btree
  end

  create_table "user_roles", force: :cascade do |t|
    t.integer  "user_id",    null: false
    t.integer  "role_id",    null: false
    t.integer  "unity_id"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["role_id"], name: "index_user_roles_on_role_id", using: :btree
    t.index ["unity_id"], name: "index_user_roles_on_unity_id", using: :btree
    t.index ["user_id"], name: "index_user_roles_on_user_id", using: :btree
  end

  create_table "users", force: :cascade do |t|
    t.string   "email"
    t.string   "encrypted_password",                     default: "",                    null: false
    t.string   "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.integer  "sign_in_count",                          default: 0,                     null: false
    t.datetime "current_sign_in_at"
    t.datetime "last_sign_in_at"
    t.inet     "current_sign_in_ip"
    t.inet     "last_sign_in_ip"
    t.integer  "failed_attempts",                        default: 3,                     null: false
    t.string   "unlock_token"
    t.datetime "locked_at"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.string   "first_name"
    t.string   "last_name"
    t.string   "login"
    t.string   "phone"
    t.string   "cpf"
    t.boolean  "authorize_email_and_sms",                default: false
    t.string   "status",                                 default: "active"
    t.string   "kind",                                   default: "employee"
    t.integer  "student_id"
    t.datetime "activation_sent_at"
    t.boolean  "admin",                                  default: false
    t.integer  "teacher_id"
    t.integer  "current_user_role_id"
    t.integer  "current_classroom_id"
    t.integer  "current_discipline_id"
    t.integer  "current_unity_id"
    t.integer  "assumed_teacher_id"
    t.boolean  "receive_news",                           default: true
    t.boolean  "receive_news_related_daily_teacher",     default: true
    t.boolean  "receive_news_related_tools_for_parents", default: true
    t.boolean  "receive_news_related_all_matters",       default: true
    t.integer  "current_school_year"
    t.date     "expiration_date"
    t.string   "profile_picture"
    t.string   "fullname"
    t.integer  "current_knowledge_area_id"
    t.tsvector "fullname_tokens"
    t.datetime "last_activity_at",                       default: '2025-09-19 00:00:00'
    t.datetime "last_password_change",                   default: '2025-09-19 00:00:00'
    t.index ["cpf"], name: "index_users_on_cpf", unique: true, using: :btree
    t.index ["email"], name: "index_users_on_email", unique: true, using: :btree
    t.index ["fullname"], name: "index_users_on_fullname", using: :btree
    t.index ["fullname_tokens"], name: "fullname_tokens_users_idx", using: :gist
    t.index ["login"], name: "index_users_on_login", unique: true, where: "((COALESCE(login, ''::character varying))::text <> ''::text)", using: :btree
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true, using: :btree
    t.index ["student_id"], name: "index_users_on_student_id", using: :btree
    t.index ["teacher_id"], name: "unique_index_users_on_teacher_id", unique: true, using: :btree
    t.index ["unlock_token"], name: "index_users_on_unlock_token", unique: true, using: :btree
  end

  create_table "worker_batches", force: :cascade do |t|
    t.string   "main_job_class",             null: false
    t.string   "main_job_id",                null: false
    t.integer  "total_workers",  default: 0
    t.integer  "done_workers",   default: 0
    t.datetime "created_at",                 null: false
    t.datetime "updated_at",                 null: false
    t.string   "stateable_type"
    t.integer  "stateable_id"
    t.datetime "started_at"
    t.datetime "ended_at"
    t.string   "status"
    t.index ["main_job_class", "main_job_id"], name: "index_worker_batches_on_main_job_class_and_main_job_id", using: :btree
    t.index ["stateable_type", "stateable_id"], name: "index_worker_batches_on_stateable_type_and_stateable_id", using: :btree
  end

  create_table "worker_states", force: :cascade do |t|
    t.string   "kind"
    t.string   "status"
    t.datetime "created_at",                     null: false
    t.datetime "updated_at",                     null: false
    t.datetime "started_at"
    t.datetime "ended_at"
    t.integer  "worker_batch_id"
    t.json     "meta_data",       default: "{}", null: false
    t.text     "error_list",      default: [],                array: true
    t.index ["worker_batch_id"], name: "index_worker_states_on_worker_batch_id", using: :btree
  end

  add_foreign_key "absence_justification_attachments", "absence_justifications"
  add_foreign_key "absence_justifications", "classrooms"
  add_foreign_key "absence_justifications", "school_calendars"
  add_foreign_key "absence_justifications", "teachers"
  add_foreign_key "absence_justifications", "unities"
  add_foreign_key "absence_justifications_students", "absence_justifications"
  add_foreign_key "avaliation_exemptions", "avaliations"
  add_foreign_key "avaliation_exemptions", "students"
  add_foreign_key "avaliation_recovery_diary_records", "avaliations"
  add_foreign_key "avaliation_recovery_diary_records", "recovery_diary_records"
  add_foreign_key "avaliation_recovery_lowest_notes", "recovery_diary_records"
  add_foreign_key "avaliations", "classrooms"
  add_foreign_key "avaliations", "disciplines"
  add_foreign_key "avaliations", "school_calendars"
  add_foreign_key "avaliations", "test_setting_tests"
  add_foreign_key "avaliations", "test_settings"
  add_foreign_key "classrooms", "unities"
  add_foreign_key "complementary_exam_settings_grades", "complementary_exam_settings", name: "fk_cesg_complementary_exam_setting_id"
  add_foreign_key "complementary_exam_settings_grades", "grades", name: "fk_cesg_grade_id"
  add_foreign_key "complementary_exam_students", "complementary_exams"
  add_foreign_key "complementary_exam_students", "students"
  add_foreign_key "complementary_exams", "classrooms"
  add_foreign_key "complementary_exams", "disciplines"
  add_foreign_key "complementary_exams", "unities"
  add_foreign_key "conceptual_exam_values", "conceptual_exams"
  add_foreign_key "conceptual_exam_values", "disciplines"
  add_foreign_key "conceptual_exams", "classrooms"
  add_foreign_key "conceptual_exams", "students"
  add_foreign_key "content_records", "classrooms"
  add_foreign_key "content_records", "teachers"
  add_foreign_key "content_records_contents", "content_records"
  add_foreign_key "content_records_contents", "contents"
  add_foreign_key "contents_content_records", "content_records"
  add_foreign_key "contents_content_records", "contents"
  add_foreign_key "contents_lesson_plans", "contents"
  add_foreign_key "contents_lesson_plans", "lesson_plans"
  add_foreign_key "contents_teaching_plans", "contents"
  add_foreign_key "contents_teaching_plans", "teaching_plans"
  add_foreign_key "custom_rounding_table_values", "custom_rounding_tables"
  add_foreign_key "daily_frequencies", "classrooms"
  add_foreign_key "daily_frequencies", "disciplines"
  add_foreign_key "daily_frequencies", "school_calendars"
  add_foreign_key "daily_frequencies", "unities"
  add_foreign_key "daily_frequency_students", "absence_justifications_students", column: "absence_justification_student_id"
  add_foreign_key "daily_frequency_students", "daily_frequencies"
  add_foreign_key "daily_frequency_students", "students"
  add_foreign_key "daily_note_students", "daily_notes"
  add_foreign_key "daily_note_students", "students"
  add_foreign_key "daily_note_students", "transfer_notes"
  add_foreign_key "daily_notes", "avaliations"
  add_foreign_key "deficiency_students", "deficiencies"
  add_foreign_key "deficiency_students", "students"
  add_foreign_key "deficiency_students", "unities"
  add_foreign_key "descriptive_exam_students", "descriptive_exams"
  add_foreign_key "descriptive_exam_students", "students"
  add_foreign_key "descriptive_exams", "classrooms"
  add_foreign_key "descriptive_exams", "disciplines"
  add_foreign_key "discipline_content_records", "content_records"
  add_foreign_key "discipline_content_records", "disciplines"
  add_foreign_key "discipline_lesson_plans", "disciplines"
  add_foreign_key "discipline_lesson_plans", "lesson_plans"
  add_foreign_key "discipline_teaching_plans", "disciplines"
  add_foreign_key "discipline_teaching_plans", "teaching_plans"
  add_foreign_key "disciplines", "knowledge_areas"
  add_foreign_key "exam_rules", "rounding_tables"
  add_foreign_key "final_recovery_diary_records", "recovery_diary_records"
  add_foreign_key "final_recovery_diary_records", "school_calendars"
  add_foreign_key "grades", "courses"
  add_foreign_key "ieducar_api_exam_postings", "ieducar_api_configurations"
  add_foreign_key "ieducar_api_exam_postings", "school_calendar_classroom_steps"
  add_foreign_key "ieducar_api_exam_postings", "school_calendar_steps"
  add_foreign_key "ieducar_api_exam_postings", "users", column: "author_id"
  add_foreign_key "ieducar_api_synchronizations", "ieducar_api_configurations"
  add_foreign_key "ieducar_api_synchronizations", "users", column: "author_id"
  add_foreign_key "infrequency_trackings", "classrooms"
  add_foreign_key "infrequency_trackings", "students"
  add_foreign_key "knowledge_area_content_records", "content_records"
  add_foreign_key "knowledge_area_content_records_areas", "knowledge_area_content_records", name: "content_record_on_knowledge_area_content_records_areas_idx"
  add_foreign_key "knowledge_area_content_records_areas", "knowledge_areas", name: "knowledge_area_on_knowledge_area_content_records_areas_idx"
  add_foreign_key "knowledge_area_lesson_plan_knowledge_areas", "knowledge_area_lesson_plans", name: "knowledge_area_lesson_plans_knowledge_area_lesson_plan_id_fk"
  add_foreign_key "knowledge_area_lesson_plan_knowledge_areas", "knowledge_areas"
  add_foreign_key "knowledge_area_lesson_plans", "lesson_plans"
  add_foreign_key "knowledge_area_teaching_plan_knowledge_areas", "knowledge_area_teaching_plans", name: "ka_teaching_p_knowledge_areas_knowledge_area_teaching_plan_fk"
  add_foreign_key "knowledge_area_teaching_plan_knowledge_areas", "knowledge_areas", name: "knowledge_area_teaching_plan_knowledge_areas_knowledge_area_fk"
  add_foreign_key "knowledge_area_teaching_plans", "teaching_plans"
  add_foreign_key "lesson_plan_attachments", "lesson_plans"
  add_foreign_key "lesson_plans", "classrooms"
  add_foreign_key "lesson_plans", "school_calendars"
  add_foreign_key "lesson_plans", "teachers"
  add_foreign_key "lessons_board_lesson_weekdays", "lessons_board_lessons"
  add_foreign_key "lessons_board_lessons", "lessons_boards"
  add_foreign_key "objectives_lesson_plans", "lesson_plans"
  add_foreign_key "objectives_lesson_plans", "objectives"
  add_foreign_key "objectives_teaching_plans", "objectives"
  add_foreign_key "objectives_teaching_plans", "teaching_plans"
  add_foreign_key "observation_diary_record_attachments", "observation_diary_records", name: "fk_observation_diary_record_id"
  add_foreign_key "observation_diary_record_note_students", "observation_diary_record_notes", name: "obs_diary_record_note_students_observat_diary_record_note_id_fk"
  add_foreign_key "observation_diary_record_note_students", "students"
  add_foreign_key "observation_diary_record_notes", "observation_diary_records"
  add_foreign_key "observation_diary_records", "classrooms"
  add_foreign_key "observation_diary_records", "disciplines"
  add_foreign_key "observation_diary_records", "school_calendars"
  add_foreign_key "observation_diary_records", "teachers"
  add_foreign_key "recovery_diary_record_students", "recovery_diary_records"
  add_foreign_key "recovery_diary_record_students", "students"
  add_foreign_key "recovery_diary_records", "classrooms"
  add_foreign_key "recovery_diary_records", "disciplines"
  add_foreign_key "recovery_diary_records", "unities"
  add_foreign_key "recovery_exam_rules", "exam_rules"
  add_foreign_key "role_permissions", "roles"
  add_foreign_key "roles", "users", column: "author_id"
  add_foreign_key "rounding_table_values", "rounding_tables"
  add_foreign_key "school_calendar_classroom_steps", "school_calendar_classrooms"
  add_foreign_key "school_calendar_classrooms", "classrooms"
  add_foreign_key "school_calendar_classrooms", "school_calendars"
  add_foreign_key "school_calendar_events", "classrooms"
  add_foreign_key "school_calendar_events", "courses"
  add_foreign_key "school_calendar_events", "grades"
  add_foreign_key "school_calendar_events", "school_calendar_event_batches", column: "batch_id"
  add_foreign_key "school_calendar_events", "school_calendars"
  add_foreign_key "school_calendar_steps", "school_calendars"
  add_foreign_key "school_calendars", "unities"
  add_foreign_key "school_term_recovery_diary_records", "recovery_diary_records"
  add_foreign_key "school_term_type_steps", "school_term_types"
  add_foreign_key "specific_steps", "classrooms"
  add_foreign_key "specific_steps", "disciplines"
  add_foreign_key "student_enrollment_classrooms", "student_enrollments"
  add_foreign_key "student_enrollment_exempted_disciplines", "disciplines", name: "fk_exempted_disciplines_discipline_id"
  add_foreign_key "student_enrollment_exempted_disciplines", "student_enrollments", name: "fk_exempted_disciplines_student_enrollment_id"
  add_foreign_key "student_enrollments", "students"
  add_foreign_key "students_users", "students"
  add_foreign_key "students_users", "users"
  add_foreign_key "system_notification_targets", "users"
  add_foreign_key "teacher_discipline_classrooms", "classrooms"
  add_foreign_key "teacher_discipline_classrooms", "disciplines"
  add_foreign_key "teacher_discipline_classrooms", "grades"
  add_foreign_key "teacher_discipline_classrooms", "teachers"
  add_foreign_key "teaching_plan_attachments", "teaching_plans"
  add_foreign_key "teaching_plans", "grades"
  add_foreign_key "teaching_plans", "school_term_type_steps"
  add_foreign_key "teaching_plans", "school_term_types"
  add_foreign_key "teaching_plans", "teachers"
  add_foreign_key "teaching_plans", "unities"
  add_foreign_key "test_setting_tests", "test_settings"
  add_foreign_key "test_settings", "school_term_type_steps"
  add_foreign_key "transfer_notes", "classrooms"
  add_foreign_key "transfer_notes", "disciplines"
  add_foreign_key "transfer_notes", "students"
  add_foreign_key "transfer_notes", "teachers"
  add_foreign_key "unique_daily_frequency_students", "classrooms"
  add_foreign_key "unique_daily_frequency_students", "students"
  add_foreign_key "unities", "users", column: "author_id"
  add_foreign_key "unity_equipments", "unities"
  add_foreign_key "user_logins", "users"
  add_foreign_key "user_roles", "roles"
  add_foreign_key "user_roles", "unities"
  add_foreign_key "user_roles", "users"
  add_foreign_key "users", "classrooms", column: "current_classroom_id"
  add_foreign_key "users", "disciplines", column: "current_discipline_id"
  add_foreign_key "users", "knowledge_areas", column: "current_knowledge_area_id"
  add_foreign_key "users", "students"
  add_foreign_key "users", "teachers"
  add_foreign_key "users", "teachers", column: "assumed_teacher_id"
  add_foreign_key "users", "unities", column: "current_unity_id"
  add_foreign_key "users", "user_roles", column: "current_user_role_id"
  add_foreign_key "worker_states", "worker_batches"

  create_view "mvw_infrequency_tracking_students", materialized: true, sql_definition: <<-SQL
      SELECT students.id,
      students.name,
      EXTRACT(year FROM infrequency_trackings.notification_date) AS year
     FROM (infrequency_trackings
       JOIN students ON ((students.id = infrequency_trackings.student_id)))
    GROUP BY students.id, students.name, infrequency_trackings.notification_date;
  SQL
  create_view "grouped_disciplines", sql_definition: <<-SQL
      SELECT uuid,
      group_descriptors,
      knowledge_area_id,
      classroom_id,
      classroom_description,
      description,
      discipline_id,
      label_color,
      year,
      unity_id,
      teacher_id
     FROM ( SELECT (((teacher_discipline_classrooms.classroom_id)::text || '-'::text) || (min(teacher_discipline_classrooms.discipline_id))::text) AS uuid,
              knowledge_areas.group_descriptors,
              disciplines.knowledge_area_id,
              teacher_discipline_classrooms.classroom_id,
              classrooms.description AS classroom_description,
              knowledge_areas.description,
              min(teacher_discipline_classrooms.discipline_id) AS discipline_id,
              classrooms.label_color,
              classrooms.year,
              classrooms.unity_id,
              teacher_discipline_classrooms.teacher_id
             FROM (((disciplines
               JOIN knowledge_areas ON ((knowledge_areas.id = disciplines.knowledge_area_id)))
               JOIN teacher_discipline_classrooms ON ((teacher_discipline_classrooms.discipline_id = disciplines.id)))
               JOIN classrooms ON ((teacher_discipline_classrooms.classroom_id = classrooms.id)))
            WHERE (true AND (classrooms.discarded_at IS NULL) AND (knowledge_areas.group_descriptors IS TRUE))
            GROUP BY knowledge_areas.group_descriptors, disciplines.knowledge_area_id, teacher_discipline_classrooms.classroom_id, classrooms.description, knowledge_areas.description, classrooms.label_color, classrooms.year, classrooms.unity_id, teacher_discipline_classrooms.teacher_id
          UNION
           SELECT (((teacher_discipline_classrooms.classroom_id)::text || '-'::text) || (teacher_discipline_classrooms.discipline_id)::text) AS uuid,
              knowledge_areas.group_descriptors,
              disciplines.knowledge_area_id,
              teacher_discipline_classrooms.classroom_id,
              classrooms.description AS classroom_description,
              disciplines.description,
              teacher_discipline_classrooms.discipline_id,
              classrooms.label_color,
              classrooms.year,
              classrooms.unity_id,
              teacher_discipline_classrooms.teacher_id
             FROM (((disciplines
               JOIN knowledge_areas ON ((knowledge_areas.id = disciplines.knowledge_area_id)))
               JOIN teacher_discipline_classrooms ON ((teacher_discipline_classrooms.discipline_id = disciplines.id)))
               JOIN classrooms ON ((teacher_discipline_classrooms.classroom_id = classrooms.id)))
            WHERE (true AND (classrooms.discarded_at IS NULL) AND (knowledge_areas.group_descriptors IS FALSE))) disciplines_and_knowledge_area
    ORDER BY classroom_description, description;
  SQL
  create_view "mvw_infrequency_tracking_classrooms", materialized: true, sql_definition: <<-SQL
      SELECT classrooms.id,
      classrooms.description,
      classrooms.year,
      classrooms_grades.grade_id,
      classrooms.unity_id
     FROM ((infrequency_trackings
       JOIN classrooms ON ((classrooms.id = infrequency_trackings.classroom_id)))
       JOIN classrooms_grades ON ((classrooms_grades.classroom_id = classrooms.id)))
    GROUP BY classrooms.id, classrooms.description, classrooms.year, classrooms_grades.grade_id, classrooms.unity_id;
  SQL
  create_view "mvw_content_record_by_school_classroom_teachers", materialized: true, sql_definition: <<-SQL
      SELECT content_records.id,
      content_records.record_date,
      unities.id AS unity_id,
      unities.name AS unity,
      classrooms.id AS classroom_id,
      classrooms.description AS classroom,
      teachers.id AS teacher_id,
      teachers.name AS teacher,
      now() AS last_refresh
     FROM ((((((content_records
       JOIN classrooms ON ((classrooms.id = content_records.classroom_id)))
       JOIN unities ON ((unities.id = classrooms.unity_id)))
       JOIN unity_school_days ON (((unity_school_days.unity_id = unities.id) AND (unity_school_days.school_day = content_records.record_date))))
       JOIN teachers ON ((teachers.id = content_records.teacher_id)))
       JOIN discipline_content_records ON ((discipline_content_records.content_record_id = content_records.id)))
       JOIN teacher_discipline_classrooms ON (((teacher_discipline_classrooms.teacher_id = content_records.teacher_id) AND (teacher_discipline_classrooms.classroom_id = content_records.classroom_id) AND (teacher_discipline_classrooms.discipline_id = discipline_content_records.discipline_id) AND (teacher_discipline_classrooms.discarded_at IS NULL))))
  UNION ALL
   SELECT content_records.id,
      content_records.record_date,
      unities.id AS unity_id,
      unities.name AS unity,
      classrooms.id AS classroom_id,
      classrooms.description AS classroom,
      teachers.id AS teacher_id,
      teachers.name AS teacher,
      now() AS last_refresh
     FROM ((((((content_records
       JOIN classrooms ON ((classrooms.id = content_records.classroom_id)))
       JOIN unities ON ((unities.id = classrooms.unity_id)))
       JOIN unity_school_days ON (((unity_school_days.unity_id = unities.id) AND (unity_school_days.school_day = content_records.record_date))))
       JOIN teachers ON ((teachers.id = content_records.teacher_id)))
       JOIN knowledge_area_content_records ON ((knowledge_area_content_records.content_record_id = content_records.id)))
       JOIN teacher_discipline_classrooms ON (((teacher_discipline_classrooms.teacher_id = content_records.teacher_id) AND (teacher_discipline_classrooms.classroom_id = content_records.classroom_id) AND (teacher_discipline_classrooms.discarded_at IS NULL))));
  SQL
  create_view "mvw_frequency_by_school_classroom_teachers", materialized: true, sql_definition: <<-SQL
      SELECT daily_frequencies.frequency_date,
      unities.id AS unity_id,
      unities.name AS unity,
      classrooms.id AS classroom_id,
      classrooms.description AS classroom,
      teachers.id AS teacher_id,
      teachers.name AS teacher,
      now() AS last_refresh
     FROM (((((daily_frequencies
       JOIN classrooms ON ((classrooms.id = daily_frequencies.classroom_id)))
       JOIN unities ON ((unities.id = classrooms.unity_id)))
       JOIN unity_school_days ON (((unity_school_days.unity_id = unities.id) AND (unity_school_days.school_day = daily_frequencies.frequency_date))))
       JOIN teachers ON ((teachers.id = daily_frequencies.owner_teacher_id)))
       JOIN teacher_discipline_classrooms ON (((teacher_discipline_classrooms.teacher_id = daily_frequencies.owner_teacher_id) AND (teacher_discipline_classrooms.classroom_id = daily_frequencies.classroom_id) AND (teacher_discipline_classrooms.discipline_id = daily_frequencies.discipline_id) AND (teacher_discipline_classrooms.discarded_at IS NULL))))
    WHERE (daily_frequencies.discipline_id IS NOT NULL)
  UNION ALL
   SELECT daily_frequencies.frequency_date,
      unities.id AS unity_id,
      unities.name AS unity,
      classrooms.id AS classroom_id,
      classrooms.description AS classroom,
      teachers.id AS teacher_id,
      teachers.name AS teacher,
      now() AS last_refresh
     FROM (((((daily_frequencies
       JOIN classrooms ON ((classrooms.id = daily_frequencies.classroom_id)))
       JOIN unities ON ((unities.id = classrooms.unity_id)))
       JOIN unity_school_days ON (((unity_school_days.unity_id = unities.id) AND (unity_school_days.school_day = daily_frequencies.frequency_date))))
       JOIN teachers ON ((teachers.id = daily_frequencies.owner_teacher_id)))
       JOIN teacher_discipline_classrooms ON (((teacher_discipline_classrooms.teacher_id = daily_frequencies.owner_teacher_id) AND (teacher_discipline_classrooms.classroom_id = daily_frequencies.classroom_id) AND (teacher_discipline_classrooms.discarded_at IS NULL))));
  SQL
  create_view "grouped_teacher_discipline_classrooms", sql_definition: <<-SQL
      SELECT tdc.id AS link_id,
      tdc.teacher_id,
      tdc.classroom_id
     FROM (teacher_discipline_classrooms tdc
       JOIN ( SELECT tdc_1.teacher_id,
              tdc_1.classroom_id,
              ka.id AS knowledge_area_id,
              ( SELECT disciplines.id
                     FROM disciplines
                    WHERE ((disciplines.knowledge_area_id = ka.id) AND (disciplines.grouper = true))
                   LIMIT 1) AS grouper_id,
              count(*) AS count
             FROM ((teacher_discipline_classrooms tdc_1
               JOIN disciplines d ON ((d.id = tdc_1.discipline_id)))
               JOIN knowledge_areas ka ON ((ka.id = d.knowledge_area_id)))
            WHERE (true AND (tdc_1.discarded_at IS NULL) AND (ka.group_descriptors = true))
            GROUP BY tdc_1.teacher_id, tdc_1.classroom_id, ka.id
           HAVING (count(*) = 1)) g ON (((tdc.teacher_id = g.teacher_id) AND (tdc.classroom_id = g.classroom_id) AND (tdc.discipline_id = g.grouper_id))));
  SQL
  create_view "daily_note_statuses", sql_definition: <<-SQL
      SELECT id AS daily_note_id,
          CASE
              WHEN (EXISTS ( SELECT daily_notes.id
                 FROM ((daily_notes
                   JOIN daily_note_students ON ((daily_notes.id = daily_note_students.daily_note_id)))
                   JOIN avaliations ON ((daily_notes.avaliation_id = avaliations.id)))
                WHERE ((daily_note_students.note IS NULL) AND (daily_note_students.active = true) AND (daily_note_students.transfer_note_id IS NULL) AND (daily_note_students.discarded_at IS NULL) AND (NOT (EXISTS ( SELECT 1
                         FROM avaliation_exemptions
                        WHERE ((avaliation_exemptions.avaliation_id = daily_notes.avaliation_id) AND (avaliation_exemptions.student_id = daily_note_students.student_id))))) AND (EXISTS ( SELECT 1
                         FROM ((student_enrollment_classrooms
                           JOIN classrooms_grades ON (((student_enrollment_classrooms.classrooms_grade_id = classrooms_grades.id) AND (classrooms_grades.classroom_id = avaliations.classroom_id))))
                           JOIN student_enrollments ON (((student_enrollment_classrooms.student_enrollment_id = student_enrollments.id) AND (student_enrollments.student_id = daily_note_students.student_id) AND (((student_enrollment_classrooms.left_at)::text = ''::text) OR ((avaliations.test_date < (student_enrollment_classrooms.left_at)::date) AND (avaliations.test_date >= (student_enrollment_classrooms.joined_at)::date))) AND (student_enrollments.active = 1)))))) AND (daily_notes.id = outer_daily_notes.id)))) THEN 'incomplete'::text
              ELSE 'complete'::text
          END AS status
     FROM daily_notes outer_daily_notes;
  SQL
end
