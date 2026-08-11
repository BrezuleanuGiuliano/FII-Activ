type IconName = 'shoe' | 'dumbbell' | 'ball' | 'racket' | 'bottle' | 'shirt' | 'default';

function iconFor(text: string): IconName {
  const value = text.toLowerCase();
  if (value.includes('incalt') || value.includes('pantof') || value.includes('ghete')) return 'shoe';
  if (value.includes('gantere') || value.includes('fitness')) return 'dumbbell';
  if (value.includes('ming')) return 'ball';
  if (value.includes('rachet')) return 'racket';
  if (value.includes('hidratare') || value.includes('sticla') || value.includes('bidon')) return 'bottle';
  if (value.includes('imbrac') || value.includes('tricou') || value.includes('sort')) return 'shirt';
  return 'default';
}

export function SportEquipmentIcon({ label }: { label: string }) {
  const icon = iconFor(label);
  return (
    <svg className="equipment-icon" viewBox="0 0 64 64" aria-hidden="true">
      {icon === 'shoe' && <path d="M10 39 C22 43 34 42 52 34 L58 43 C46 52 23 52 7 46 Z M17 30 L27 38 M28 27 L38 34" />}
      {icon === 'dumbbell' && <path d="M7 25 H17 V19 H25 V45 H17 V39 H7 Z M25 32 H39 M39 19 H47 V25 H57 V39 H47 V45 H39 Z" />}
      {icon === 'ball' && <><circle cx="32" cy="32" r="23" /><path d="M14 28 C24 20 38 20 50 28 M20 49 C24 37 38 30 54 32 M32 9 C31 22 24 32 11 39" /></>}
      {icon === 'racket' && <path d="M39 9 C50 15 51 31 42 40 C34 48 20 45 15 35 C10 25 16 12 27 8 C31 7 35 7 39 9 Z M24 42 L11 56 M16 51 L8 43" />}
      {icon === 'bottle' && <path d="M25 9 H39 V18 L44 25 V54 C44 58 20 58 20 54 V25 L25 18 Z M24 34 H40" />}
      {icon === 'shirt' && <path d="M22 12 L32 18 L42 12 L54 22 L46 32 L42 28 V54 H22 V28 L18 32 L10 22 Z" />}
      {icon === 'default' && <path d="M12 42 L32 10 L52 42 Z M20 42 H44 V54 H20 Z" />}
    </svg>
  );
}
