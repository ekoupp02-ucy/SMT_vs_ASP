%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a2).
ptarc(p0,t4,a0).
ptarc(p0,t8,a0).
ptarc(p2,t6,a2).
ptarc(p3,t2,a2).
ptarc(p4,t5,a0).
ptarc(p4,t9,a0).
ptarc(p5,t0,a0).
ptarc(p6,t7,a6).
ptarc(p6,t7,a3).
ptarc(p6,t7,a0).
ptarcb(p6,t7,a5,a7).
ptarc(p8,t3,a0).
tparc(t0,p4,a0).
tparc(t1,p3,a2).
tparc(t2,p2,a2).
tparc(t3,p6,a0).
tparc(t4,p3,a0).
tparc(t5,p4,a0).
tparc(t6,p5,a2).
tparcb(t7,p1,a5,a7).
tparc(t7,p7,a3).
tparc(t7,p9,a0).
tparc(t7,p9,a6).
tparc(t8,p3,a0).
tparc(t9,p8,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p6,a3,0).
holds(p6,a6,0).
holdsbonds(p6,a5,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
