%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a5).
ptarc(p2,t6,a3).
ptarc(p3,t0,a2).
ptarc(p4,t4,a5).
ptarc(p5,t3,a3).
ptarcb(p6,t5,a2,a3).
ptarcb(p7,t2,a2,a3).
ptarc(p8,t1,a5).
tparc(t0,p1,a2).
tparc(t1,p4,a5).
tparcb(t2,p6,a2,a3).
tparc(t3,p2,a3).
tparc(t4,p5,a5).
tparcb(t5,p3,a2,a3).
tparc(t6,p7,a3).
tparc(t7,p8,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a4,0).
holds(p0,a5,0).
holdsbonds(p6,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
