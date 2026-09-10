%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t0,a5).
ptarc(p0,t0,a0).
ptarc(p0,t0,a2).
ptarc(p0,t0,a1).
ptarc(p2,t1,a2).
ptarc(p3,t2,a7).
ptarc(p4,t3,a7).
ptarc(p4,t4,a7).
ptarc(p5,t5,a0).
ptarc(p6,t7,a2).
ptarc(p7,t6,a5).
ptarcb(p7,t6,a1,a2).
ptarc(p8,t8,a7).
ptarc(p9,t9,a0).
tparc(t0,p6,a2).
tparc(t0,p7,a1).
tparc(t0,p7,a5).
tparc(t0,p9,a0).
tparc(t1,p7,a2).
tparc(t2,p4,a7).
tparc(t3,p8,a7).
tparc(t4,p4,a7).
tparc(t5,p3,a0).
tparc(t6,p5,a5).
tparcb(t6,p5,a1,a2).
tparc(t7,p6,a2).
tparc(t8,p2,a7).
tparc(t9,p1,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p3,a7,0).
holdsbonds(p7,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
