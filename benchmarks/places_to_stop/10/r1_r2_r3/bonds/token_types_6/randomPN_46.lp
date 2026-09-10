%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a5).
ptarc(p2,t4,a2).
ptarc(p3,t2,a2).
ptarc(p4,t3,a5).
ptarc(p5,t5,a2).
ptarc(p6,t0,a2).
ptarcb(p6,t0,a1,a2).
ptarc(p7,t6,a0).
ptarc(p8,t7,a2).
ptarc(p9,t8,a2).
tparc(t0,p1,a2).
tparcb(t0,p1,a1,a2).
tparc(t1,p4,a5).
tparc(t2,p2,a2).
tparc(t3,p3,a5).
tparc(t4,p9,a2).
tparc(t5,p8,a2).
tparc(t6,p5,a0).
tparc(t7,p6,a2).
tparc(t8,p7,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p7,a0,0).
holdsbonds(p6,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
