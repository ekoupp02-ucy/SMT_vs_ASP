%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a3).
ptarcb(p3,t1,a0,a7).
ptarc(p4,t3,a3).
ptarc(p4,t5,a7).
ptarc(p5,t0,a3).
ptarcb(p5,t0,a1,a5).
ptarc(p6,t5,a2).
ptarcb(p7,t4,a0,a7).
ptarcb(p9,t2,a2,a3).
tparcb(t0,p1,a1,a5).
tparc(t0,p4,a3).
tparcb(t1,p8,a0,a7).
tparcb(t2,p5,a2,a3).
tparc(t3,p4,a3).
tparcb(t4,p2,a0,a7).
tparc(t5,p9,a3).
tparcb(t5,p9,a2,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a4,0).
holds(p0,a6,0).
holdsbonds(p3,a0,a7,0).
holdsbonds(p5,a1,a5,0).
holdsbonds(p9,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
