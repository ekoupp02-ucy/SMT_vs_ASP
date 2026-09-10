%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a6).
ptarc(p2,t2,a3).
ptarc(p2,t4,a2).
ptarc(p2,t4,a0).
ptarc(p2,t4,a6).
ptarc(p2,t9,a7).
ptarc(p3,t3,a7).
ptarc(p3,t10,a6).
ptarc(p5,t0,a6).
ptarcb(p6,t6,a0,a6).
ptarc(p7,t7,a6).
ptarc(p8,t8,a6).
ptarc(p9,t5,a4).
tparc(t0,p7,a6).
tparc(t1,p2,a6).
tparc(t2,p2,a3).
tparc(t3,p1,a7).
tparcb(t4,p4,a0,a2).
tparc(t4,p6,a6).
tparc(t5,p1,a4).
tparcb(t6,p5,a0,a6).
tparc(t7,p8,a6).
tparc(t8,p3,a6).
tparc(t9,p2,a7).
tparc(t10,p9,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a5,0).
holds(p2,a2,0).
holds(p2,a3,0).
holds(p2,a7,0).
holds(p9,a4,0).
holdsbonds(p6,a0,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
