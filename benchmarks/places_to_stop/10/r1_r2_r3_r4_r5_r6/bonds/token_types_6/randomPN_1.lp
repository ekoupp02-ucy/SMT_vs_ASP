%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p2,t0,a0).
ptarcb(p3,t2,a3,a5).
ptarc(p4,t3,a1).
ptarc(p4,t3,a2).
ptarc(p6,t4,a1).
ptarc(p7,t5,a0).
ptarc(p8,t6,a1).
ptarc(p8,t6,a2).
ptarcb(p8,t6,a3,a5).
tparc(t0,p8,a0).
tparc(t1,p7,a0).
tparcb(t2,p4,a3,a5).
tparc(t3,p6,a1).
tparc(t3,p1,a2).
tparc(t4,p5,a1).
tparc(t5,p2,a0).
tparcb(t6,p9,a3,a5).
tparcb(t6,p9,a2,a3).
tparc(t6,p3,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a4,0).
holds(p4,a1,0).
holds(p4,a2,0).
holdsbonds(p3,a3,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
