%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a7).
ptarc(p0,t7,a5).
ptarc(p2,t0,a6).
ptarc(p2,t0,a7).
ptarc(p2,t0,a5).
ptarc(p2,t0,a0).
ptarc(p2,t6,a3).
ptarc(p4,t2,a7).
ptarcb(p4,t2,a3,a7).
ptarc(p6,t3,a0).
ptarc(p7,t5,a7).
ptarc(p7,t9,a5).
ptarc(p8,t8,a5).
ptarc(p9,t4,a6).
tparc(t0,p6,a0).
tparc(t0,p8,a5).
tparcb(t0,p3,a6,a7).
tparc(t1,p4,a7).
tparc(t2,p2,a7).
tparcb(t2,p2,a3,a7).
tparc(t3,p5,a0).
tparc(t4,p1,a6).
tparc(t5,p1,a7).
tparc(t6,p2,a3).
tparc(t7,p4,a5).
tparc(t8,p7,a5).
tparc(t9,p9,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p2,a0,0).
holds(p2,a6,0).
holdsbonds(p4,a3,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
