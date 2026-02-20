-- Create Home Inventory Table
create table home_inventory (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references auth.users not null,
  name text not null,
  amount text,
  status text check (status in ('Available', 'Required', 'Finished')) default 'Required',
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- Create Kids Items Table
create table kids_items (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references auth.users not null,
  category text not null, -- 'books', 'stationery', 'sports', 'homework', 'exam', 'syllabus'
  name text not null,
  status text check (status in ('Needed', 'Completed')) default 'Needed',
  due_date date,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- Create Office Tasks Table
create table office_tasks (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references auth.users not null,
  employee_name text not null,
  task_description text not null,
  due_date date not null,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- Enable Row Level Security (RLS)
alter table home_inventory enable row level security;
alter table kids_items enable row level security;
alter table office_tasks enable row level security;

-- Create Policies (Allow users to see only their own data)
create policy "Users can view their own inventory" on home_inventory
  for select using (auth.uid() = user_id);

create policy "Users can insert their own inventory" on home_inventory
  for insert with check (auth.uid() = user_id);

create policy "Users can update their own inventory" on home_inventory
  for update using (auth.uid() = user_id);

create policy "Users can delete their own inventory" on home_inventory
  for delete using (auth.uid() = user_id);

-- Kids Items Policies
create policy "Users can view their own kids items" on kids_items
  for select using (auth.uid() = user_id);

create policy "Users can insert their own kids items" on kids_items
  for insert with check (auth.uid() = user_id);

create policy "Users can update their own kids items" on kids_items
  for update using (auth.uid() = user_id);

create policy "Users can delete their own kids items" on kids_items
  for delete using (auth.uid() = user_id);

-- Office Tasks Policies
create policy "Users can view their own office tasks" on office_tasks
  for select using (auth.uid() = user_id);

create policy "Users can insert their own office tasks" on office_tasks
  for insert with check (auth.uid() = user_id);

create policy "Users can update their own office tasks" on office_tasks
  for update using (auth.uid() = user_id);

create policy "Users can delete their own office tasks" on office_tasks
  for delete using (auth.uid() = user_id);
