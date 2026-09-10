%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t1,a3,a5).
ptarc(p0,t2,a0).
ptarc(p2,t3,a0).
ptarc(p3,t4,a0).
ptarc(p4,t0,a0).
ptarc(p5,t5,a0).
ptarc(p6,t8,a0).
ptarc(p7,t7,a0).
ptarc(p8,t6,a1).
ptarc(p8,t6,a5).
tparc(t0,p7,a0).
tparcb(t1,p1,a3,a5).
tparc(t2,p2,a0).
tparc(t3,p5,a0).
tparc(t4,p4,a0).
tparc(t5,p3,a0).
tparc(t6,p1,a1).
tparc(t6,p9,a5).
tparc(t7,p6,a0).
tparc(t8,p8,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p8,a1,0).
holdsbonds(p0,a3,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
