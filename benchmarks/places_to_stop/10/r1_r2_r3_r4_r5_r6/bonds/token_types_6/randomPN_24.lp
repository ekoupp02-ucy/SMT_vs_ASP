%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p0,t3,a0).
ptarc(p2,t4,a4).
ptarc(p3,t5,a0).
ptarc(p4,t2,a0).
ptarc(p4,t2,a2).
ptarc(p4,t2,a5).
ptarc(p4,t2,a3).
ptarcb(p5,t0,a0,a5).
ptarc(p6,t7,a0).
ptarc(p8,t6,a5).
ptarc(p9,t8,a2).
tparcb(t0,p9,a0,a5).
tparc(t1,p6,a0).
tparcb(t2,p9,a0,a2).
tparc(t2,p1,a3).
tparc(t2,p1,a5).
tparc(t3,p3,a0).
tparc(t4,p4,a4).
tparc(t5,p5,a0).
tparc(t6,p2,a5).
tparc(t7,p8,a0).
tparc(t8,p7,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p2,a4,0).
holds(p4,a2,0).
holds(p4,a3,0).
holdsbonds(p5,a0,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
