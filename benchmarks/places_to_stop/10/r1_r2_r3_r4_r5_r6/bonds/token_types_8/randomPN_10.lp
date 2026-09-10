%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t9,a1).
ptarc(p2,t4,a7).
ptarc(p2,t4,a5).
ptarcb(p2,t4,a0,a6).
ptarc(p3,t8,a3).
ptarc(p4,t0,a7).
ptarc(p4,t6,a5).
ptarc(p4,t7,a6).
ptarc(p6,t5,a5).
ptarc(p7,t2,a5).
ptarcb(p8,t3,a5,a7).
ptarc(p9,t1,a3).
tparc(t0,p1,a7).
tparc(t1,p3,a3).
tparc(t2,p6,a5).
tparcb(t3,p4,a5,a7).
tparcb(t4,p5,a0,a6).
tparcb(t4,p5,a6,a7).
tparc(t4,p8,a5).
tparc(t5,p2,a5).
tparc(t6,p1,a5).
tparc(t7,p4,a6).
tparc(t8,p7,a3).
tparc(t9,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p3,a3,0).
holdsbonds(p2,a0,a6,0).
holdsbonds(p8,a5,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
