%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a2).
ptarc(p2,t5,a0).
ptarc(p3,t2,a0).
ptarcb(p3,t2,a2,a4).
ptarc(p4,t7,a2).
ptarc(p5,t4,a0).
ptarc(p6,t0,a5).
ptarc(p7,t8,a0).
ptarc(p8,t3,a5).
ptarc(p9,t6,a2).
tparc(t0,p1,a5).
tparc(t1,p4,a2).
tparc(t2,p5,a0).
tparcb(t2,p5,a2,a4).
tparc(t3,p3,a5).
tparc(t4,p2,a0).
tparc(t5,p7,a0).
tparc(t6,p6,a2).
tparc(t7,p8,a2).
tparc(t8,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a3,0).
holds(p2,a0,0).
holds(p6,a5,0).
holdsbonds(p3,a2,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
