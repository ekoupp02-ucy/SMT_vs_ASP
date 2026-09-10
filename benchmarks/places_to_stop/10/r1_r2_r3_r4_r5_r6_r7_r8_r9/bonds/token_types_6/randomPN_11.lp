%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a1).
ptarc(p0,t4,a0).
ptarc(p0,t8,a5).
ptarc(p3,t2,a5).
ptarc(p4,t0,a5).
ptarc(p4,t6,a0).
ptarcb(p4,t1,a4,a5).
ptarc(p5,t4,a5).
ptarc(p5,t5,a1).
ptarc(p7,t7,a4).
ptarc(p8,t4,a2).
ptarc(p9,t9,a0).
tparc(t0,p3,a5).
tparcb(t1,p1,a4,a5).
tparc(t2,p2,a5).
tparc(t3,p5,a1).
tparc(t4,p8,a2).
tparcb(t4,p9,a0,a5).
tparc(t5,p5,a1).
tparc(t6,p3,a0).
tparc(t7,p6,a4).
tparc(t8,p5,a5).
tparc(t9,p4,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a3,0).
holds(p8,a2,0).
holdsbonds(p4,a4,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
