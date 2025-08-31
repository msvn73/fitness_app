# Supabase Backend Plan for Fitness App

## Overview
This document outlines the backend setup for the fitness app using Supabase with anonymous authentication and persistent device_id tracking.

## Database Schema

### 1. Profiles Table
```sql
CREATE TABLE profiles (
  user_id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  device_id TEXT NOT NULL,
  username TEXT,
  email TEXT,
  full_name TEXT,
  height_cm INTEGER,
  weight_kg DECIMAL(5,2),
  birth_date DATE,
  gender TEXT CHECK (gender IN ('male', 'female', 'other')),
  fitness_level TEXT CHECK (fitness_level IN ('beginner', 'intermediate', 'advanced')),
  goals TEXT[],
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Enable RLS
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;

-- RLS Policy: Users can only access their own profile
CREATE POLICY "Users can view own profile" ON profiles
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own profile" ON profiles
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own profile" ON profiles
  FOR UPDATE USING (auth.uid() = user_id);
```

### 2. Workouts Table
```sql
CREATE TABLE workouts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  description TEXT,
  workout_type TEXT CHECK (workout_type IN ('strength', 'cardio', 'flexibility', 'mixed')),
  duration_minutes INTEGER,
  difficulty TEXT CHECK (difficulty IN ('beginner', 'intermediate', 'advanced')),
  is_template BOOLEAN DEFAULT false,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Enable RLS
ALTER TABLE workouts ENABLE ROW LEVEL SECURITY;

-- RLS Policy: Users can only access their own workouts
CREATE POLICY "Users can view own workouts" ON workouts
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own workouts" ON workouts
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own workouts" ON workouts
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "Users can delete own workouts" ON workouts
  FOR DELETE USING (auth.uid() = user_id);
```

### 3. Exercises Table
```sql
CREATE TABLE exercises (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  workout_id UUID NOT NULL REFERENCES workouts(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  description TEXT,
  muscle_group TEXT,
  equipment TEXT,
  sets INTEGER,
  reps INTEGER,
  weight_kg DECIMAL(5,2),
  duration_seconds INTEGER,
  rest_seconds INTEGER,
  order_index INTEGER,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Enable RLS
ALTER TABLE exercises ENABLE ROW LEVEL SECURITY;

-- RLS Policy: Users can only access exercises from their own workouts
CREATE POLICY "Users can view own exercises" ON exercises
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM workouts 
      WHERE workouts.id = exercises.workout_id 
      AND workouts.user_id = auth.uid()
    )
  );

CREATE POLICY "Users can insert own exercises" ON exercises
  FOR INSERT WITH CHECK (
    EXISTS (
      SELECT 1 FROM workouts 
      WHERE workouts.id = exercises.workout_id 
      AND workouts.user_id = auth.uid()
    )
  );

CREATE POLICY "Users can update own exercises" ON exercises
  FOR UPDATE USING (
    EXISTS (
      SELECT 1 FROM workouts 
      WHERE workouts.id = exercises.workout_id 
      AND workouts.user_id = auth.uid()
    )
  );

CREATE POLICY "Users can delete own exercises" ON exercises
  FOR DELETE USING (
    EXISTS (
      SELECT 1 FROM workouts 
      WHERE workouts.id = exercises.workout_id 
      AND workouts.user_id = auth.uid()
    )
  );
```

### 4. Weight Records Table
```sql
CREATE TABLE weight_records (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  weight_kg DECIMAL(5,2) NOT NULL,
  body_fat_percentage DECIMAL(4,2),
  muscle_mass_kg DECIMAL(5,2),
  water_percentage DECIMAL(4,2),
  notes TEXT,
  date DATE NOT NULL DEFAULT CURRENT_DATE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Enable RLS
ALTER TABLE weight_records ENABLE ROW LEVEL SECURITY;

-- RLS Policy: Users can only access their own weight records
CREATE POLICY "Users can view own weight records" ON weight_records
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own weight records" ON weight_records
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own weight records" ON weight_records
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "Users can delete own weight records" ON weight_records
  FOR DELETE USING (auth.uid() = user_id);
```

### 5. Body Measurements Table
```sql
CREATE TABLE body_measurements (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  chest_cm DECIMAL(5,2),
  waist_cm DECIMAL(5,2),
  hips_cm DECIMAL(5,2),
  biceps_cm DECIMAL(5,2),
  forearms_cm DECIMAL(5,2),
  thighs_cm DECIMAL(5,2),
  calves_cm DECIMAL(5,2),
  neck_cm DECIMAL(5,2),
  shoulders_cm DECIMAL(5,2),
  notes TEXT,
  date DATE NOT NULL DEFAULT CURRENT_DATE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Enable RLS
ALTER TABLE body_measurements ENABLE ROW LEVEL SECURITY;

-- RLS Policy: Users can only access their own body measurements
CREATE POLICY "Users can view own body measurements" ON body_measurements
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own body measurements" ON body_measurements
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own body measurements" ON body_measurements
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "Users can delete own body measurements" ON body_measurements
  FOR DELETE USING (auth.uid() = user_id);
```

### 6. Workout Sessions Table
```sql
CREATE TABLE workout_sessions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  workout_id UUID REFERENCES workouts(id) ON DELETE SET NULL,
  start_time TIMESTAMP WITH TIME ZONE NOT NULL,
  end_time TIMESTAMP WITH TIME ZONE,
  duration_minutes INTEGER,
  notes TEXT,
  rating INTEGER CHECK (rating >= 1 AND rating <= 5),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Enable RLS
ALTER TABLE workout_sessions ENABLE ROW LEVEL SECURITY;

-- RLS Policy: Users can only access their own workout sessions
CREATE POLICY "Users can view own workout sessions" ON workout_sessions
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own workout sessions" ON workout_sessions
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own workout sessions" ON workout_sessions
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "Users can delete own workout sessions" ON workout_sessions
  FOR DELETE USING (auth.uid() = user_id);
```

## Authentication Setup

### 1. Enable Anonymous Auth
```sql
-- In Supabase Dashboard > Authentication > Settings
-- Enable "Enable anonymous sign-ins"
```

### 2. Custom Claims for Device ID
```sql
-- Function to set device_id in user metadata
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS trigger AS $$
BEGIN
  INSERT INTO public.profiles (user_id, device_id)
  VALUES (new.id, new.raw_user_meta_data->>'device_id');
  RETURN new;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Trigger to automatically create profile on user signup
CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE PROCEDURE public.handle_new_user();
```

## Flutter Integration Steps

### 1. Update Supabase Config
```dart
// lib/config/supabase_config.dart
class SupabaseConfig {
  static const String url = 'YOUR_ACTUAL_SUPABASE_URL';
  static const String anonKey = 'YOUR_ACTUAL_SUPABASE_ANON_KEY';
  // ... rest of the config
}
```

### 2. Initialize in main.dart
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    await SupabaseService.initialize();
  } catch (e) {
    print('Supabase initialization error: $e');
  }
  
  runApp(const FitnessApp());
}
```

### 3. Usage in Screens
```dart
// Example: Save workout
await SupabaseService.saveWorkout({
  'name': 'Chest Workout',
  'workout_type': 'strength',
  'duration_minutes': 45,
  'difficulty': 'intermediate',
});

// Example: Get weight records
final weightRecords = await SupabaseService.getWeightRecords();
```

## Security Features

1. **Row Level Security (RLS)**: All tables have RLS enabled
2. **User Isolation**: Users can only access their own data
3. **Anonymous Authentication**: No login required, device-based identification
4. **Device ID Persistence**: Data persists across app reinstalls
5. **Automatic Profile Creation**: Profiles created automatically on first use

## Performance Optimizations

1. **Indexes**: Add indexes on frequently queried columns
```sql
CREATE INDEX idx_workouts_user_id ON workouts(user_id);
CREATE INDEX idx_weight_records_user_id_date ON weight_records(user_id, date);
CREATE INDEX idx_body_measurements_user_id_date ON body_measurements(user_id, date);
```

2. **Partitioning**: Consider partitioning large tables by date
3. **Caching**: Implement client-side caching for frequently accessed data

## Monitoring and Analytics

1. **Database Logs**: Monitor query performance
2. **User Analytics**: Track anonymous user engagement
3. **Error Monitoring**: Monitor authentication and data access errors
