%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a5).
ptarc(p2,t4,a0).
ptarc(p3,t6,a5).
ptarcb(p4,t9,a2,a4).
ptarc(p5,t1,a2).
ptarc(p5,t5,a0).
ptarcb(p6,t0,a2,a4).
ptarc(p8,t7,a4).
ptarc(p8,t8,a4).
ptarc(p9,t3,a4).
tparcb(t0,p7,a2,a4).
tparc(t1,p1,a2).
tparc(t2,p3,a5).
tparc(t3,p8,a4).
tparc(t4,p5,a0).
tparc(t5,p5,a0).
tparc(t6,p6,a5).
tparc(t7,p2,a4).
tparc(t8,p8,a4).
tparcb(t9,p9,a2,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p2,a0,0).
holdsbonds(p4,a2,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
