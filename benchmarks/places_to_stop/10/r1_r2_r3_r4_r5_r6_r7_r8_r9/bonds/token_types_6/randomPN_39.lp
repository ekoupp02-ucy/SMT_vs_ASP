%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a1).
ptarc(p0,t7,a3).
ptarc(p2,t2,a0).
ptarcb(p2,t2,a1,a5).
ptarc(p3,t0,a4).
ptarc(p4,t4,a4).
ptarc(p5,t3,a4).
ptarc(p6,t7,a5).
ptarc(p7,t6,a1).
ptarcb(p8,t1,a0,a4).
ptarc(p9,t8,a4).
tparc(t0,p1,a4).
tparcb(t1,p1,a0,a4).
tparc(t2,p7,a0).
tparcb(t2,p7,a1,a5).
tparc(t3,p9,a4).
tparc(t4,p2,a4).
tparc(t5,p5,a1).
tparc(t6,p3,a1).
tparcb(t7,p8,a3,a5).
tparc(t8,p4,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a3,0).
holdsbonds(p2,a1,a5,0).
holdsbonds(p8,a0,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
