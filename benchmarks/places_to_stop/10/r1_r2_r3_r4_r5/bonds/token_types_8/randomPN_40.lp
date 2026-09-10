%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t2,a2,a7).
ptarc(p0,t3,a1).
ptarc(p0,t8,a1).
ptarc(p3,t6,a7).
ptarc(p4,t4,a7).
ptarc(p5,t1,a7).
ptarc(p6,t0,a3).
ptarc(p7,t7,a0).
ptarcb(p7,t7,a1,a6).
ptarcb(p8,t5,a2,a7).
ptarc(p9,t9,a1).
tparc(t0,p1,a3).
tparc(t1,p1,a7).
tparcb(t2,p8,a2,a7).
tparc(t3,p9,a1).
tparc(t4,p3,a7).
tparcb(t5,p5,a2,a7).
tparc(t6,p6,a7).
tparc(t7,p2,a0).
tparcb(t7,p2,a1,a6).
tparc(t8,p7,a1).
tparc(t9,p4,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a4,0).
holds(p0,a5,0).
holds(p6,a3,0).
holds(p7,a0,0).
holdsbonds(p0,a2,a7,0).
holdsbonds(p7,a1,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
