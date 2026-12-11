String appointmentStatusLabel(String status) => switch (status) {
      'pending' => 'در انتظار تأیید',
      'confirmed' => 'تأیید شده',
      'cancelled' => 'لغو شده',
      'completed' => 'انجام شده',
      'no_show' => 'عدم حضور',
      _ => status,
    };
