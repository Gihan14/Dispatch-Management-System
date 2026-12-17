start :-
    nl,   
    write('================================================'),nl,
    write('=== Welcome to University Book System ==='), nl,
    write('================================================'),nl,
    show_departments, nl,
    write('Select your department: '),nl,
    read(Department),
    write('You selected: '), write(Department), nl,
    show_department(Department),

    nl,
    write('Select your degree: '),nl,
    read(Degree),
    write('You selected: '), write(Degree), nl,

    write('Select year (1-4): '),nl, read(Year),
    write('Select your semester (1-2): '),nl, read(Semester),

    nl,
    write('--- User Authentication ---'), nl,
    write('Enter Username: '),nl,
    read(Username),
    write('Enter Password: '),nl,
    read(_Password),

    nl,
    write('Welcome '), write(Username), write('!'), nl,
    write('You have successfully logged in to the '),
    write(Degree), write(' program in '),
    write(Department), write(' department.'), nl,

    show_materials(Degree, Year, Semester, Username).



% DEPARTMENTS

department('computing').
department('management').

show_departments :-
    write('--- Available Departments ---'), nl,
    department(D),
    write('  - '), write(D), nl,
    fail.
show_departments.



% DEGREES

degree('computing', 'software engineering').
degree('computing', 'data science').
degree('management', 'business management').
degree('management', 'human resources').

show_department(Department) :-
    nl,
    write('--- Degrees in '), write(Department), write(' Department ---'), nl,
    degree(Department, DegreeName),
    write('  * '), write(DegreeName), nl,
    fail.
show_department(_).



% MATERIALS


% --- software engineering year 1 sem 1 ---
materials('software engineering', 1, 1, 'Programming',            'unavailable').
materials('software engineering', 1, 1, 'Algorithms',             'unavailable').
materials('software engineering', 1, 1, 'Databases',              'unavailable').
materials('software engineering', 1, 1, 'Embedded Systems',       'available').
materials('software engineering', 1, 1, 'Application Development','unavailable').
materials('software engineering', 1, 1, 'Project Management',     'unavailable').

% --- software engineering year 1 sem 2 ---
materials('software engineering', 1, 2, 'Object-Oriented Programming',    'unavailable').
materials('software engineering', 1, 2, 'Mathematics for Computing II',   'available').
materials('software engineering', 1, 2, 'Data Structures & Algorithms I', 'available').
materials('software engineering', 1, 2, 'Operating Systems Basics',       'unavailable').
materials('software engineering', 1, 2, 'Web Development Fundamentals',   'unavailable').
materials('software engineering', 1, 2, 'Ethics & Professional Practice', 'available').

% --- software engineering year 2 sem 1 ---
materials('software engineering', 2, 1, 'Data Structures & Algorithms II',  'unavailable').
materials('software engineering', 2, 1, 'Software Design & Architecture',   'available').
materials('software engineering', 2, 1, 'Database Management Systems',      'available').
materials('software engineering', 2, 1, 'Computer Networks',                'unavailable').
materials('software engineering', 2, 1, 'Human Computer Interaction (HCI)', 'available').
materials('software engineering', 2, 1, 'Probability & Statistics',         'unavailable').

% --- software engineering year 2 sem 2 ---
materials('software engineering', 2, 2, 'Software Engineering Principles',                 'unavailable').
materials('software engineering', 2, 2, 'Advanced Programming (OOP / Design Patterns)',    'available').
materials('software engineering', 2, 2, 'Web Application Development',                     'unavailable').
materials('software engineering', 2, 2, 'Mobile Application Development',                  'available').
materials('software engineering', 2, 2, 'Computer Security Fundamentals',                  'available').
materials('software engineering', 2, 2, 'Research Methods',                                'available').

% --- software engineering year 3 sem 1 ---
materials('software engineering', 3, 1, 'Software Project Management',            'available').
materials('software engineering', 3, 1, 'Distributed Systems',                    'available').
materials('software engineering', 3, 1, 'Artificial Intelligence Basics',         'available').
materials('software engineering', 3, 1, 'Cloud Computing',                        'available').
materials('software engineering', 3, 1, 'Elective I (e.g. Game Dev / IoT)',       'available').
materials('software engineering', 3, 1, 'IT Governance',                          'available').

% --- software engineering year 3 sem 2 ---
materials('software engineering', 3, 2, 'Machine Learning',            'available').
materials('software engineering', 3, 2, 'DevOps & CI/CD',              'unavailable').
materials('software engineering', 3, 2, 'Big Data Technologies',       'available').
materials('software engineering', 3, 2, 'Cybersecurity Advanced',      'available').
materials('software engineering', 3, 2, 'Elective II',                 'unavailable').
materials('software engineering', 3, 2, 'Group Project II',            'available').

% --- software engineering year 4 sem 1 ---
materials('software engineering', 4, 1, 'Software Quality Assurance & Testing',    'available').
materials('software engineering', 4, 1, 'Enterprise Application Development',      'unavailable').
materials('software engineering', 4, 1, 'Advanced Topics in SE',                   'unavailable').
materials('software engineering', 4, 1, 'Research Project (Part I)',               'available').
materials('software engineering', 4, 1, 'Elective III',                            'unavailable').
materials('software engineering', 4, 1, 'Project Management',                      'available').

% --- software engineering year 4 sem 2 ---
materials('software engineering', 4, 2, 'Professional Ethics',                  'available').
materials('software engineering', 4, 2, 'Enterprise Application Development',   'unavailable').
materials('software engineering', 4, 2, 'Advanced Software Engineering',        'available').
materials('software engineering', 4, 2, 'Parallel Computing',                   'unavailable').
materials('software engineering', 4, 2, 'Information Systems',                  'available').
materials('software engineering', 4, 2, 'Emerging Technologies',                'unavailable').

% --- data science year 1 sem 1 ---
materials('data science', 1, 1, 'Programming',        'available').
materials('data science', 1, 1, 'Mathematics',        'available').
materials('data science', 1, 1, 'Machine Learning',   'available').
materials('data science', 1, 1, 'Data Handling',      'unavailable').
materials('data science', 1, 1, 'Data Visualization', 'available').
materials('data science', 1, 1, 'Domain Expertise',   'available').

% --- data science year 1 sem 2 ---
materials('data science', 1, 2, 'Programming Fundamentals (Python)',   'unavailable').
materials('data science', 1, 2, 'Introduction to Data Science',        'unavailable').
materials('data science', 1, 2, 'Mathematics for Data Science I',      'available').
materials('data science', 1, 2, 'Computer Systems Basics',             'unavailable').
materials('data science', 1, 2, 'Communication Skills',                'available').
materials('data science', 1, 2, 'Statistics I',                        'available').

% --- data science year 2 sem 1 ---
materials('data science', 2, 1, 'Object-Oriented Programming',       'available').
materials('data science', 2, 1, 'Mathematics for Data Science II',   'available').
materials('data science', 2, 1, 'Data Structures & Algorithms',      'available').
materials('data science', 2, 1, 'Database Systems',                  'available').
materials('data science', 2, 1, 'Statistics II',                     'available').
materials('data science', 2, 1, 'Data Visualization Basics',         'available').

% --- data science year 2 sem 2 ---
materials('data science', 2, 2, 'Probability & Statistics',       'available').
materials('data science', 2, 2, 'Data Mining',                    'available').
materials('data science', 2, 2, 'Database Management Systems',    'available').
materials('data science', 2, 2, 'Linear Algebra',                 'unavailable').
materials('data science', 2, 2, 'Data Cleaning & Preprocessing',  'available').
materials('data science', 2, 2, 'Software Engineering Basics',    'available').

% --- data science year 3 sem 1 ---
materials('data science', 3, 1, 'Machine Learning I',           'available').
materials('data science', 3, 1, 'Big Data Fundamentals',        'available').
materials('data science', 3, 1, 'Data Visualization Advanced',  'unavailable').
materials('data science', 3, 1, 'Cloud Computing Basics',       'unavailable').
materials('data science', 3, 1, 'Research Methods',             'unavailable').
materials('data science', 3, 1, 'Optimization Techniques',      'available').

% --- data science year 3 sem 2 ---
materials('data science', 3, 2, 'Machine Learning II',          'available').
materials('data science', 3, 2, 'Deep Learning Basics',         'unavailable').
materials('data science', 3, 2, 'Natural Language Processing',  'unavailable').
materials('data science', 3, 2, 'Data Warehousing',             'unavailable').
materials('data science', 3, 2, 'Time Series Analysis',         'unavailable').
materials('data science', 3, 2, 'Elective I',                   'unavailable').

% --- data science year 4 sem 1 ---
materials('data science', 4, 1, 'Advanced Machine Learning',   'available').
materials('data science', 4, 1, 'Artificial Intelligence',     'available').
materials('data science', 4, 1, 'Big Data Analytics',          'unavailable').
materials('data science', 4, 1, 'Data Security & Privacy',     'unavailable').
materials('data science', 4, 1, 'Business Intelligence',       'available').
materials('data science', 4, 1, 'Elective II',                 'unavailable').

% --- data science year 4 sem 2 ---
materials('data science', 4, 2, 'Data Science Applications',     'available').
materials('data science', 4, 2, 'Advanced Data Visualization',   'unavailable').
materials('data science', 4, 2, 'Distributed Computing',         'unavailable').
materials('data science', 4, 2, 'Data Ethics',                   'unavailable').
materials('data science', 4, 2, 'Elective III',                  'unavailable').
materials('data science', 4, 2, 'Decision Support Systems',      'unavailable').

% --- business management year 1 sem 1 ---
materials('business management', 1, 1, 'Introduction to Business Management',   'unavailable').
materials('business management', 1, 1, 'Principles of Management',              'unavailable').
materials('business management', 1, 1, 'Business Mathematics',                  'unavailable').
materials('business management', 1, 1, 'Financial Accounting I',                'available').
materials('business management', 1, 1, 'Microeconomics',                        'unavailable').
materials('business management', 1, 1, 'Communication Skills',                  'unavailable').

% --- business management year 1 sem 2 ---
materials('business management', 1, 2, 'Organizational Behavior',  'unavailable').
materials('business management', 1, 2, 'Financial Accounting II',  'available').
materials('business management', 1, 2, 'Macroeconomics',           'available').
materials('business management', 1, 2, 'Business Statistics',      'unavailable').
materials('business management', 1, 2, 'Marketing Fundamentals',   'unavailable').
materials('business management', 1, 2, 'Business Law',             'available').

% --- business management year 2 sem 1 ---
materials('business management', 2, 1, 'Human Resource Management',     'unavailable').
materials('business management', 2, 1, 'Cost & Management Accounting',  'available').
materials('business management', 2, 1, 'Operations Management',         'available').
materials('business management', 2, 1, 'Business Finance',              'unavailable').
materials('business management', 2, 1, 'Management Information Systems','available').
materials('business management', 2, 1, 'Business Communication',        'unavailable').

% --- business management year 2 sem 2 ---
materials('business management', 2, 2, 'business management Principles',                 'unavailable').
materials('business management', 2, 2, 'Advanced Programming (OOP / Design Patterns)',   'available').
materials('business management', 2, 2, 'Web Application Development',                    'unavailable').
materials('business management', 2, 2, 'Mobile Application Development',                 'available').
materials('business management', 2, 2, 'Computer Security Fundamentals',                 'available').
materials('business management', 2, 2, 'Research Methods',                               'available').

% --- business management year 3 sem 1 ---
materials('business management', 3, 1, 'Strategic Management',     'available').
materials('business management', 3, 1, 'Marketing Management',     'available').
materials('business management', 3, 1, 'Financial Management',     'available').
materials('business management', 3, 1, 'Entrepreneurship',         'available').
materials('business management', 3, 1, 'Research Methods',         'available').
materials('business management', 3, 1, 'Business Ethics',          'available').

% --- business management year 3 sem 2 ---
materials('business management', 3, 2, 'International Business',    'available').
materials('business management', 3, 2, 'Project Management',        'unavailable').
materials('business management', 3, 2, 'Supply Chain Management',   'available').
materials('business management', 3, 2, 'Consumer Behavior',         'available').
materials('business management', 3, 2, 'E-Commerce',                'available').
materials('business management', 3, 2, 'Elective I',                'available').

% --- business management year 4 sem 1 ---
materials('business management', 4, 1, 'Corporate Finance',             'available').
materials('business management', 4, 1, 'Leadership & Team Management',  'unavailable').
materials('business management', 4, 1, 'Business Analytics',            'unavailable').
materials('business management', 4, 1, 'Digital Marketing',             'available').
materials('business management', 4, 1, 'Organizational Development' ,   'available').
materials('business management', 4, 1, 'Elective II',                   'available').

% --- business management year 4 sem 2 ---
materials('business management', 4, 2, 'Strategic Marketing',         'available').
materials('business management', 4, 2, 'Risk Management',             'unavailable').
materials('business management', 4, 2, 'Innovation Management',       'available').
materials('business management', 4, 2, 'Corporate Governance',        'unavailable').
materials('business management', 4, 2, 'Elective III',                'available').
materials('business management', 4, 2, 'Business Negotiation',        'unavailable').



% --- human resources year 1 sem 1 ---
materials('human resources', 1, 1, 'Introduction to Business Management',  'unavailable').
materials('human resources', 1, 1, 'Principles of Management',             'unavailable').
materials('human resources', 1, 1, 'Business Mathematics',                 'unavailable').
materials('human resources', 1, 1, 'Financial Accounting I',               'available').
materials('human resources', 1, 1, 'Microeconomics',                       'unavailable').
materials('human resources', 1, 1, 'Communication Skills',                 'unavailable').

% --- human resources year 1 sem 2 ---
materials('human resources', 1, 2, 'Organizational Behavior',  'unavailable').
materials('human resources', 1, 2, 'Financial Accounting II',  'available').
materials('human resources', 1, 2, 'Macroeconomics',           'available').
materials('human resources', 1, 2, 'Business Statistics',      'unavailable').
materials('human resources', 1, 2, 'Marketing Fundamentals',   'unavailable').
materials('human resources', 1, 2, 'Business Law',             'available').

% --- human resources year 2 sem 1 ---
materials('human resources', 2, 1, 'Human Resource Management',      'unavailable').
materials('human resources', 2, 1, 'Cost & Management Accounting',   'available').
materials('human resources', 2, 1, 'Operations Management',          'available').
materials('human resources', 2, 1, 'Business Finance',               'unavailable').
materials('human resources', 2, 1, 'Management Information Systems', 'available').
materials('human resources', 2, 1, 'Business Communication',         'unavailable').

% --- human resources year 2 sem 2 ---
materials('human resources', 2, 2, 'Strategic Management',      'unavailable').
materials('human resources', 2, 2, 'Marketing Management',      'available').
materials('human resources', 2, 2, 'Financial Management',      'unavailable').
materials('human resources', 2, 2, 'Entrepreneurship',          'available').
materials('human resources', 2, 2, 'Research Methods',          'available').
materials('human resources', 2, 2, 'Business Ethics',           'available').

% --- human resources year 3 sem 1 ---
materials('human resources', 3, 1, 'International Business',    'available').
materials('human resources', 3, 1, 'Project Management',        'available').
materials('human resources', 3, 1, 'Supply Chain Management',   'available').
materials('human resources', 3, 1, 'Consumer Behavior',         'available').
materials('human resources', 3, 1, 'E-Commerce',                'available').
materials('human resources', 3, 1, 'Elective I',                'available').

% --- human resources year 3 sem 2 ---
materials('human resources', 3, 2, 'Corporate Finance',                'available').
materials('human resources', 3, 2, 'Leadership & Team Management',     'unavailable').
materials('human resources', 3, 2, 'Business Analytics',               'available').
materials('human resources', 3, 2, 'Organizational Development',       'available').
materials('human resources', 3, 2, 'Digital Marketing',                'unavailable').
materials('human resources', 3, 2, 'Elective II',                      'available').

% --- human resources year 4 sem 1 ---
materials('human resources', 4, 1, 'Strategic Marketing',           'available').
materials('human resources', 4, 1, 'Risk Management',               'unavailable').
materials('human resources', 4, 1, 'Innovation Management',         'unavailable').
materials('human resources', 4, 1, 'Corporate Governance',          'available').
materials('human resources', 4, 1, 'Elective III',                  'unavailable').
materials('human resources', 4, 1, 'Business Negotiation',          'available').

% --- human resources year 4 sem 2 ---
materials('human resources', 4, 2, 'Advanced Business Strategy',    'available').
materials('human resources', 4, 2, 'Global Business Environment',   'unavailable').
materials('human resources', 4, 2, 'Change Management',             'available').
materials('human resources', 4, 2, 'Business Policy',               'unavailable').
materials('human resources', 4, 2, 'Elective IV',                   'available').
materials('human resources', 4, 2, 'Professional Practice',         'unavailable').

% SHOW MATERIALS - main predicate


show_materials(Degree, Year, Sem, Username) :-
    % collect available and unavailable into lists using findall
    findall(S, materials(Degree, Year, Sem, S, 'available'),   AvailableList),
    findall(S, materials(Degree, Year, Sem, S, 'unavailable'), UnavailableList),

    % print available
    nl,
    write('================================================'),nl,
    write('--- Available Subjects ---'), nl,
    write('================================================'),nl,

    print_available_list(AvailableList),

    % print unavailable with future date
    nl,
    write('================================================'),nl,
    write('--- Unavailable Subjects ---'), nl,
    write('================================================'),nl,

    print_unavailable_list(UnavailableList),

    % ask ONE pickup date for all available books
    nl,
    ask_pickup_date(AvailableList, Username).


% PRINT AVAILABLE LIST

print_available_list([]).
print_available_list([H|T]) :-
    write('  [AVAILABLE]   '), write(H), nl,
    print_available_list(T).


% PRINT UNAVAILABLE LIST (with available-after date)


print_unavailable_list([]).
print_unavailable_list([H|T]) :-
    get_time(CurrentTime),
    stamp_date_time(CurrentTime, TodayDate, local),
    add_ten_days(TodayDate, FutureDate),
    FutureDate = date(FYear, FMonth, FDay, _, _, _, _, _, _),
    write('  [UNAVAILABLE] '), write(H),
    write(' -- Available after: '),
    write(FDay), write('/'), write(FMonth), write('/'), write(FYear), nl,
    print_unavailable_list(T).



% ASK ONE PICKUP DATE


% Case 1: no available books
ask_pickup_date([], _) :-
    write('No available books to pick up at this time.'), nl.

% Case 2: there are available books — ask once, print confirmation

ask_pickup_date(AvailableList, Username) :-
    AvailableList \= [],
    write('Enter pickup date for all books (e.g. 2026-05-10): '),nl,
    read(PickupDate),
    nl,
    write('========================================'), nl,
    write(' Booking Confirmed!'), nl,
    write('========================================'), nl,
    write(' Student     : '), write(Username), nl,
    write(' Pickup Date : '), write(PickupDate), nl,
    write(' Books       :'), nl,
    print_booking_list(AvailableList),
    write('========================================'), nl.

print_booking_list([]).
print_booking_list([H|T]) :-
    write('   - '), write(H), nl,
    print_booking_list(T).


% DATE HELPER

add_ten_days(TodayDate, FutureDate) :-
    TenDaysInSeconds = 864000,
    date_time_stamp(TodayDate, Stamp),
    NewStamp is Stamp + TenDaysInSeconds,
    stamp_date_time(NewStamp, FutureDate, local).
