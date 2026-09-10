%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a7).
ptarc(p3,t1,a2).
ptarc(p3,t8,a3).
ptarc(p4,t2,a2).
ptarc(p5,t0,a7).
ptarc(p5,t0,a1).
ptarcb(p5,t0,a2,a4).
ptarc(p5,t6,a2).
ptarcb(p5,t6,a3,a5).
ptarc(p6,t5,a7).
ptarc(p7,t7,a7).
ptarc(p8,t3,a4).
ptarc(p9,t9,a7).
tparcb(t0,p3,a2,a4).
tparcb(t0,p3,a1,a2).
tparc(t0,p9,a7).
tparc(t1,p4,a2).
tparc(t2,p2,a2).
tparc(t3,p4,a4).
tparc(t4,p6,a7).
tparc(t5,p7,a7).
tparcb(t6,p1,a3,a5).
tparc(t6,p3,a2).
tparc(t7,p5,a7).
tparc(t8,p8,a3).
tparc(t9,p1,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p5,a1,0).
holdsbonds(p5,a2,a4,0).
holdsbonds(p5,a3,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
