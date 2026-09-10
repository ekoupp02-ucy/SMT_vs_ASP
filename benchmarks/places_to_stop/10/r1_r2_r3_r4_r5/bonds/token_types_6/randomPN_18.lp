%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a0).
ptarcb(p0,t2,a1,a5).
ptarc(p2,t3,a4).
ptarc(p3,t1,a4).
ptarc(p4,t5,a4).
ptarc(p6,t0,a4).
ptarc(p6,t0,a0).
ptarc(p7,t4,a3).
ptarc(p8,t6,a3).
ptarc(p9,t7,a4).
tparc(t0,p1,a0).
tparc(t0,p5,a4).
tparc(t1,p9,a4).
tparc(t2,p3,a0).
tparcb(t2,p3,a1,a5).
tparc(t3,p4,a4).
tparc(t4,p8,a3).
tparc(t5,p7,a4).
tparc(t6,p6,a3).
tparc(t7,p2,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p2,a4,0).
holds(p7,a3,0).
holdsbonds(p0,a1,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
