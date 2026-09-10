%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a3).
ptarcb(p0,t2,a0,a1).
ptarc(p3,t4,a5).
ptarc(p4,t1,a4).
ptarc(p5,t3,a1).
ptarc(p5,t7,a3).
ptarc(p6,t8,a5).
ptarc(p7,t5,a3).
ptarc(p8,t6,a4).
ptarc(p9,t0,a2).
ptarc(p9,t0,a3).
ptarc(p9,t0,a1).
ptarc(p9,t0,a5).
tparc(t0,p2,a2).
tparc(t0,p2,a5).
tparc(t0,p5,a1).
tparc(t0,p5,a3).
tparc(t1,p8,a4).
tparc(t2,p7,a3).
tparcb(t2,p7,a0,a1).
tparc(t3,p1,a1).
tparc(t4,p6,a5).
tparc(t5,p4,a3).
tparc(t6,p3,a4).
tparc(t7,p1,a3).
tparc(t8,p9,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p3,a5,0).
holds(p4,a4,0).
holds(p9,a2,0).
holdsbonds(p0,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
