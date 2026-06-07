# Semestre Selection Logic

## Overview

The selection system is split across two widgets: `SemestreCard` owns its own visual toggle state, and `OnBoardingSemestre` owns the authoritative list of selected semestres.

---

## SemestreCard — internal toggle with a gate

```dart
bool _selected = false;

void _toggle() {
  if (!_selected && (widget.canSelect?.call() == false)) return;
  setState(() => _selected = !_selected);
  widget.onToggle?.call(widget.numeroSemestre, _selected);
}
```

**Key decisions:**

1. `_selected` lives inside the card's `State`. The card renders its own color bar and number color based on it — no `setState` needed in the parent to update visuals.

2. Before toggling **on**, the card calls `canSelect()` (provided by the parent). If it returns `false`, `_toggle` returns early — the card never changes state, so there is no visual flash or need to revert.

3. Toggling **off** always succeeds (the condition only guards `!_selected`, i.e. going from unselected → selected).

4. After a successful toggle, `onToggle(numero, isSelected)` fires so the parent can sync its own list.

---

## OnBoardingSemestre — source of truth

```dart
final List<int> _selected = [];

void _onCardToggle(int numero, bool isSelected) {
  setState(() {
    if (isSelected) {
      _selected.add(numero);
    } else {
      _selected.remove(numero);
    }
  });
}
```

The parent passes two callbacks to each card:

```dart
SemestreCard(
  numeroSemestre: index + 1,
  onToggle: _onCardToggle,       // sync the list
  canSelect: () => _selected.length < 3,  // enforce the cap
)
```

`canSelect` is a closure that captures `_selected` at call time. Once the list reaches 3, every subsequent tap on an unselected card is silently ignored at the card level.

---

## 3-dot indicator

```dart
Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: List.generate(3, (i) {
    final filled = i < _selected.length;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: filled
            ? AppColors.primaryDarkBlue
            : AppColors.semesterChipUnselectedBackground,
      ),
    );
  }),
)
```

`_selected.length` drives dot fill directly. Dot `i` is filled when `i < _selected.length`, so dots fill left-to-right and empty right-to-left as the user selects and deselects cards. Because `_selected` is in the parent's `State`, every `_onCardToggle` call triggers a `setState` which rebuilds the dot row automatically.

---

## Data flow summary

```
tap card
  │
  ▼
canSelect() ──false──▶ early return (nothing changes)
  │
 true
  │
  ▼
card setState(_selected = !_selected)   ← visual update
  │
  ▼
onToggle(numero, isSelected)
  │
  ▼
parent setState → _selected list updated
  │
  ├──▶ canSelect closure now reflects new length
  └──▶ dot row rebuilds
```
