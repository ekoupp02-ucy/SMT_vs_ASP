%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a2).
ptarc(p2,t4,a2).
ptarc(p3,t0,a0).
ptarc(p4,t8,a5).
ptarc(p5,t3,a5).
ptarcb(p5,t3,a2,a5).
ptarc(p6,t5,a0).
ptarc(p7,t6,a0).
ptarc(p8,t7,a0).
ptarc(p9,t2,a1).
tparc(t0,p6,a0).
tparc(t1,p2,a2).
tparc(t2,p3,a1).
tparc(t3,p4,a5).
tparcb(t3,p4,a2,a5).
tparc(t4,p5,a2).
tparc(t5,p7,a0).
tparc(t6,p8,a0).
tparc(t7,p1,a0).
tparc(t8,p9,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p0,a4,0).
holds(p3,a0,0).
holds(p9,a1,0).
holdsbonds(p5,a2,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
