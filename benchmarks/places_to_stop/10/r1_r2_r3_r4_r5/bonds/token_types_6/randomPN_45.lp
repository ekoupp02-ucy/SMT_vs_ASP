%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a5).
ptarc(p2,t2,a3).
ptarc(p3,t0,a3).
ptarcb(p3,t0,a3,a5).
ptarc(p4,t3,a5).
ptarc(p4,t5,a4).
ptarc(p5,t4,a5).
ptarc(p6,t6,a3).
ptarc(p7,t9,a3).
ptarc(p8,t8,a3).
ptarc(p9,t7,a0).
tparc(t0,p8,a3).
tparcb(t0,p8,a3,a5).
tparc(t1,p4,a5).
tparc(t2,p6,a3).
tparc(t3,p5,a5).
tparc(t4,p2,a5).
tparc(t5,p5,a4).
tparc(t6,p3,a3).
tparc(t7,p1,a0).
tparc(t8,p7,a3).
tparc(t9,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p4,a4,0).
holds(p9,a0,0).
holdsbonds(p3,a3,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
