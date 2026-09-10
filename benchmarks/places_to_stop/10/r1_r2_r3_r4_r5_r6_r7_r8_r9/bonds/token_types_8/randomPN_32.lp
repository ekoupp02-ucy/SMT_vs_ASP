%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t0,a1).
ptarc(p0,t2,a1).
ptarc(p0,t2,a7).
ptarc(p0,t2,a0).
ptarc(p0,t6,a0).
ptarc(p2,t3,a3).
ptarc(p2,t3,a6).
ptarc(p2,t3,a7).
ptarcb(p3,t1,a0,a7).
ptarc(p4,t0,a0).
ptarc(p5,t4,a7).
ptarc(p5,t9,a4).
ptarc(p6,t5,a4).
ptarc(p8,t7,a5).
ptarc(p9,t8,a0).
tparc(t0,p2,a0).
tparc(t0,p1,a1).
tparcb(t1,p2,a0,a7).
tparcb(t2,p7,a1,a7).
tparc(t2,p3,a0).
tparc(t3,p2,a6).
tparc(t3,p2,a3).
tparc(t3,p5,a7).
tparc(t4,p4,a7).
tparc(t5,p5,a4).
tparc(t6,p6,a0).
tparc(t7,p5,a5).
tparc(t8,p8,a0).
tparc(t9,p9,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p2,a3,0).
holds(p2,a6,0).
holds(p5,a4,0).
holds(p8,a5,0).
holdsbonds(p3,a0,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
