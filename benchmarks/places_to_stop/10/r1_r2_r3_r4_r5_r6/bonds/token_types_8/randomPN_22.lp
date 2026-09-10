%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a4).
ptarc(p2,t2,a6).
ptarc(p2,t3,a4).
ptarc(p2,t5,a1).
ptarc(p2,t10,a7).
ptarc(p3,t4,a4).
ptarc(p4,t0,a1).
ptarc(p4,t0,a2).
ptarc(p4,t0,a6).
ptarc(p4,t0,a7).
ptarc(p5,t7,a7).
ptarc(p6,t6,a4).
ptarcb(p8,t8,a2,a7).
ptarc(p9,t9,a0).
tparcb(t0,p7,a2,a6).
tparc(t0,p8,a7).
tparc(t0,p8,a1).
tparc(t1,p3,a4).
tparc(t2,p3,a6).
tparc(t3,p3,a4).
tparc(t4,p2,a4).
tparc(t5,p4,a1).
tparc(t6,p1,a4).
tparc(t7,p6,a7).
tparcb(t8,p5,a2,a7).
tparc(t9,p3,a0).
tparc(t10,p9,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p2,a1,0).
holds(p2,a6,0).
holds(p9,a0,0).
holdsbonds(p8,a2,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
