#!/bin/bash
# Script pentru verificarea compilării tuturor modulelor Verilog

echo "========================================="
echo "  VERIFICARE COMPILARE VERILOG"
echo "========================================="
echo ""

TOTAL=0
SUCCESS=0
FAILED=0

# Testează logica digitală
echo "📁 LOGICA DIGITALĂ:"
echo "-------------------"

cd logica-digitala/

# Moore FSM
echo -n "  moore + moore_tb ... "
vlog -quiet moore.v moore_tb.v 2>/dev/null && echo "✓" && ((SUCCESS++)) || echo "✗" && ((FAILED++))
((TOTAL++))

# Counter
echo -n "  counter + counter_tb + seven_seg ... "
vlog -quiet counter.v counter_tb.v seven_seg_decoder.v 2>/dev/null && echo "✓" && ((SUCCESS++)) || echo "✗" && ((FAILED++))
((TOTAL++))

# RCA
echo -n "  rca + fac + rca_tb ... "
vlog -quiet fac.v rca.v rca_tb.v 2>/dev/null && echo "✓" && ((SUCCESS++)) || echo "✗" && ((FAILED++))
((TOTAL++))

# MUX tree
echo -n "  mux2_1 + mux_tree ... "
vlog -quiet mux2_1.v mux_tree.v mux_treetb.v 2>/dev/null && echo "✓" && ((SUCCESS++)) || echo "✗" && ((FAILED++))
((TOTAL++))

cd ..

echo ""
echo "📁 ARHITECTURA CALCULATOARELOR:"
echo "-------------------------------"

cd arhitectura-calculatoarelor/

# LFSR
echo -n "  lfs5rb + d_ff + lfs5rb_tb ... "
vlog -quiet d_ff.v lfs5rb.v lfs5rb_tb.v 2>/dev/null && echo "✓" && ((SUCCESS++)) || echo "✗" && ((FAILED++))
((TOTAL++))

# SISR
echo -n "  sisr4b ... "
vlog -quiet sisr4b.v 2>/dev/null && echo "✓" && ((SUCCESS++)) || echo "✗" && ((FAILED++))
((TOTAL++))

# Coffee machine
echo -n "  coffee_machine + coffee_machine_tb ... "
vlog -quiet coffee_machine.v coffee_machine_tb.v 2>/dev/null && echo "✓" && ((SUCCESS++)) || echo "✗" && ((FAILED++))
((TOTAL++))

# Register file
echo -n "  regfl4x8 (cu dependențe) ... "
vlog -quiet decoder2to4.v reg8.v mux2s.v regfl4x8.v regfl4x8_tb.v 2>/dev/null && echo "✓" && ((SUCCESS++)) || echo "✗" && ((FAILED++))
((TOTAL++))

# Producer-Consumer
echo -n "  prod + cons + cons_tb ... "
vlog -quiet prod.v cons.v cons_tb.v 2>/dev/null && echo "✓" && ((SUCCESS++)) || echo "✗" && ((FAILED++))
((TOTAL++))

# Counter parametrizat
echo -n "  counter_param ... "
vlog -quiet counter_param.v 2>/dev/null && echo "✓" && ((SUCCESS++)) || echo "✗" && ((FAILED++))
((TOTAL++))

cd ..

echo ""
echo "========================================="
echo "  REZULTATE:"
echo "========================================="
echo "  Total teste:    $TOTAL"
echo "  Reușite:        $SUCCESS ✓"
echo "  Eșuate:         $FAILED ✗"
echo ""

if [ $FAILED -eq 0 ]; then
    echo "🎉 TOATE MODULELE COMPILEAZĂ CORECT!"
    exit 0
else
    echo "⚠️  Unele module au erori de compilare."
    exit 1
fi
