%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a1).
ptarc(p2,t1,a5).
ptarc(p2,t5,a7).
ptarc(p3,t0,a1).
ptarc(p3,t6,a6).
ptarc(p4,t7,a5).
ptarc(p5,t2,a5).
ptarcb(p5,t2,a1,a7).
ptarc(p7,t4,a2).
ptarcb(p7,t4,a0,a4).
ptarc(p8,t8,a0).
ptarc(p9,t9,a1).
tparc(t0,p9,a1).
tparc(t1,p4,a5).
tparcb(t2,p8,a1,a7).
tparcb(t2,p8,a5,a7).
tparc(t3,p3,a1).
tparc(t4,p1,a2).
tparcb(t4,p8,a0,a4).
tparc(t5,p5,a7).
tparc(t6,p2,a6).
tparc(t7,p7,a5).
tparc(t8,p6,a0).
tparc(t9,p2,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a5,0).
holds(p3,a6,0).
holds(p7,a2,0).
holdsbonds(p5,a1,a7,0).
holdsbonds(p7,a0,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
