%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p2,t0,a5).
ptarc(p3,t2,a0).
ptarcb(p3,t2,a0,a3).
ptarc(p4,t3,a1).
ptarc(p5,t4,a4).
ptarc(p6,t5,a0).
ptarc(p7,t6,a4).
ptarc(p8,t7,a0).
ptarc(p9,t8,a5).
tparc(t0,p9,a5).
tparc(t1,p8,a0).
tparc(t2,p6,a0).
tparcb(t2,p6,a0,a3).
tparc(t3,p3,a1).
tparc(t4,p7,a4).
tparc(t5,p2,a0).
tparc(t6,p1,a4).
tparc(t7,p4,a0).
tparc(t8,p5,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p2,a5,0).
holds(p4,a1,0).
holds(p5,a4,0).
holdsbonds(p3,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
