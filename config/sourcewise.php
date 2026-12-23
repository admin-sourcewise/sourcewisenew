<?php

return [
    // Choices in the lead form's Role dropdown, in this order.
    'lead_roles' => [
        'Software Development & Engineering',
        'IT & Technical Support',
        'Product Management',
        'Data & Analytics',
        'Finance & Accounting',
        'Sales & Business Development',
        'Digital Marketing',
        'Customer Support',
        'Operations & Administration',
        'Human Resources & Recruitment',
        'Project Management',
        'Legal & Compliance',
        'Procurement & Supply Chain',
        'Other',
    ],

    // Which choice a role pill on the home page picks: by role name first, then by department slug. Anything else picks "Other".
    'lead_role_for' => [
        'fin' => 'Finance & Accounting',
        'eng' => 'Software Development & Engineering',
        'mkt' => 'Digital Marketing',
        'sup' => 'Customer Support',
        'ops' => 'Operations & Administration',
        'prd' => 'Product Management',
        'Helpdesk Agent' => 'IT & Technical Support',
        'HR Coordinator' => 'Human Resources & Recruitment',
        'Procurement Executive' => 'Procurement & Supply Chain',
        'Business Analyst' => 'Data & Analytics',
        'Data Analyst' => 'Data & Analytics',
        'Project Coordinator' => 'Project Management',
    ],

    'departments' => [
        'fin' => ['label' => 'Finance & Accounting', 'roles' => ['Accountant', 'Bookkeeper', 'Accounts Payable Assistant', 'Accounts Receivable Assistant', 'Credit Controller', 'Payroll Executive', 'Management Accountant', 'Finance Assistant']],
        'eng' => ['label' => 'Software Engineering', 'roles' => ['Backend Developer', 'Frontend Developer', 'Full-Stack Developer', 'Mobile App Developer', 'WordPress / Shopify Developer', 'QA Engineer', 'DevOps Engineer']],
        'mkt' => ['label' => 'Digital Marketing', 'roles' => ['PPC Specialist', 'SEO Analyst', 'Social Media Manager', 'Content Writer', 'Email Marketing Specialist', 'Graphic Designer', 'Marketing Analyst']],
        'sup' => ['label' => 'Customer Support', 'roles' => ['Customer Service Agent', 'Live Chat Agent', 'Helpdesk Agent', 'Order & E-commerce Support', 'Marketplace Specialist']],
        'ops' => ['label' => 'Operations & Admin', 'roles' => ['Virtual Assistant', 'Executive Assistant', 'Office Administrator', 'Data Entry Specialist', 'HR Coordinator', 'Procurement Executive', 'CRM Administrator']],
        'prd' => ['label' => 'Product & Analysis', 'roles' => ['Product Manager', 'Business Analyst', 'Data Analyst', 'Project Coordinator']],
    ],

    'phone' => '020 8952 8810',
    'phone_href' => '+442089528810',
    'email' => 'info@sourcewisesolutions.com',
    'company_no' => '15942746',
    'clients' => ['Scene Matrix Media', 'Vyom Vista', 'NC Simple Books'],
];
