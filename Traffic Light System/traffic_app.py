import streamlit as st
import time

# --- SET PAGE CONFIG ---
st.set_page_config(page_title="COAL | Traffic Light Simulator", page_icon="🚥", layout="centered")

# --- CUSTOM CSS FOR LIGHTS ---
st.markdown("""
    <style>
    .light-container {
        background-color: #333;
        padding: 20px;
        border-radius: 20px;
        width: 100px;
        display: flex;
        flex-direction: column;
        align-items: center;
        gap: 10px;
        margin: auto;
    }
    .lamp {
        width: 50px;
        height: 50px;
        border-radius: 50%;
        background-color: #222;
        box-shadow: inset 0 0 10px rgba(0,0,0,0.5);
    }
    .red { background-color: #ff4b4b; box-shadow: 0 0 20px #ff4b4b; }
    .orange { background-color: #ffa500; box-shadow: 0 0 20px #ffa500; }
    .green { background-color: #00ff00; box-shadow: 0 0 20px #00ff00; }
    .label { color: white; font-weight: bold; margin-bottom: 5px; text-align: center; }
    </style>
    """, unsafe_allow_html=True)

def draw_light(name, state):
    st.markdown(f'<div class="label">{name}</div>', unsafe_allow_html=True)
    red_class = "red" if state == "RED" else ""
    orange_class = "orange" if state == "ORANGE" else ""
    green_class = "green" if state == "GREEN" else ""
    
    st.markdown(f"""
        <div class="light-container">
            <div class="lamp {red_class}"></div>
            <div class="lamp {orange_class}"></div>
            <div class="lamp {green_class}"></div>
        </div>
    """, unsafe_allow_html=True)

# --- MAIN UI ---
st.title("🚥 COAL Digital Twin: 4-Way Traffic System")
st.info("This simulation is running the exact logic from your `main.asm` Assembly code.")

# Session state for the loop
if 'coal_step' not in st.session_state: st.session_state.coal_step = 0

# The 3 Phases from your ASM code:
PHASES = [
    {
        "L1": "GREEN", "L2": "GREEN", "L3": "RED", "L4": "RED",
        "delay": 4, "desc": "Phase 1: Side A Flow (ASM Delay 200)"
    },
    {
        "L1": "RED", "L2": "RED", "L3": "ORANGE", "L4": "ORANGE",
        "delay": 2, "desc": "Phase 2: Transition (ASM Delay 100)"
    },
    {
        "L1": "ORANGE", "L2": "ORANGE", "L3": "GREEN", "L4": "GREEN",
        "delay": 4, "desc": "Phase 3: Side B Flow (ASM Delay 200)"
    }
]

curr = PHASES[st.session_state.coal_step]

st.subheader(curr['desc'])

col1, col2 = st.columns(2)
with col1:
    draw_light("LIGHT 1 (PORTD.4)", curr['L1'])
    draw_light("LIGHT 2 (PORTD.7)", curr['L2'])
with col2:
    draw_light("LIGHT 3 (PORTB.2)", curr['L3'])
    draw_light("LIGHT 4 (PORTB.5)", curr['L4'])

# Logic loop
time.sleep(curr['delay'])
st.session_state.coal_step = (st.session_state.coal_step + 1) % len(PHASES)
st.rerun()
