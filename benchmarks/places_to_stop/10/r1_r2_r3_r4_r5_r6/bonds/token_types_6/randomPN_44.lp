%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a5).
ptarcb(p0,t6,a0,a5).
ptarc(p3,t1,a2).
ptarc(p3,t1,a1).
ptarc(p4,t3,a0).
ptarc(p5,t0,a4).
ptarc(p5,t0,a0).
ptarc(p5,t0,a2).
ptarc(p5,t0,a3).
ptarc(p6,t5,a5).
ptarc(p7,t2,a5).
ptarc(p8,t7,a4).
ptarc(p8,t8,a2).
ptarc(p9,t2,a0).
tparc(t0,p4,a3).
tparc(t0,p4,a0).
tparc(t0,p8,a2).
tparc(t0,p8,a4).
tparc(t1,p4,a1).
tparc(t1,p1,a2).
tparc(t2,p3,a0).
tparc(t2,p3,a5).
tparc(t3,p2,a0).
tparc(t4,p6,a5).
tparc(t5,p5,a5).
tparcb(t6,p9,a0,a5).
tparc(t7,p1,a4).
tparc(t8,p1,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p3,a1,0).
holds(p3,a2,0).
holds(p5,a3,0).
holds(p5,a4,0).
holdsbonds(p0,a0,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
