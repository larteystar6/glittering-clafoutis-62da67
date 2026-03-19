# TODO: Implement Click Individual Price + Auto Adjust

## Plan Breakdown & Progress

### 1. [x] Confirm plan with user
   - Plan approved: Per-fabric price editing via click on `.product-price`.

### 2. [] Add CSS for individual price edit modal
   - Fixed panel/modal per fabric, with slider/input, +/- buttons.

### 3. [] Enhance JS priceConfig
   - Load/save from localStorage.
   - `updateSinglePrice(index, newPrice)` function.

### 4. [] Add click handlers
   - Make `.product-price` clickable.
   - Show modal for specific fabric index.
   - Live auto-adjust (slider/input updates preview).

### 5. [] Integrate with existing refreshPrices()
   - Respect perFabric overrides.

### 6. [] Test & demo
   - Click price → adjust → verify single card + WhatsApp data-price.
   - Mobile touch support.

**Next step:** Implement CSS + HTML for modal.
