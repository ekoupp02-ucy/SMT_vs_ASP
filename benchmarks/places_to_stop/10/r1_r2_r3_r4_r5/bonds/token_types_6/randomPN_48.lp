%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a5).
ptarc(p0,t7,a0).
ptarc(p2,t6,a2).
ptarcb(p3,t2,a2,a3).
ptarc(p4,t0,a4).
ptarc(p5,t3,a2).
ptarc(p6,t5,a5).
ptarcb(p7,t4,a2,a3).
ptarc(p7,t6,a0).
ptarc(p8,t8,a2).
ptarc(p9,t9,a2).
tparc(t0,p1,a4).
tparc(t1,p6,a5).
tparcb(t2,p2,a2,a3).
tparc(t3,p8,a2).
tparcb(t4,p5,a2,a3).
tparc(t5,p3,a5).
tparc(t6,p5,a2).
tparc(t6,p5,a0).
tparc(t7,p6,a0).
tparc(t8,p9,a2).
tparc(t9,p4,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a5,0).
holds(p4,a4,0).
holdsbonds(p3,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
