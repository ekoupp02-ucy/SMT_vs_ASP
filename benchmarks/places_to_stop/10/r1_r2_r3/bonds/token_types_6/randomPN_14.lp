%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a5).
ptarc(p2,t8,a3).
ptarc(p3,t3,a5).
ptarc(p4,t2,a3).
ptarc(p5,t4,a4).
ptarcb(p5,t4,a3,a4).
ptarc(p6,t5,a4).
ptarc(p7,t0,a4).
ptarc(p8,t7,a1).
ptarc(p9,t6,a1).
tparc(t0,p5,a4).
tparc(t1,p3,a5).
tparc(t2,p2,a3).
tparc(t3,p4,a5).
tparc(t4,p6,a4).
tparcb(t4,p6,a3,a4).
tparc(t5,p1,a4).
tparc(t6,p8,a1).
tparc(t7,p7,a1).
tparc(t8,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a5,0).
holds(p8,a1,0).
holdsbonds(p5,a3,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
