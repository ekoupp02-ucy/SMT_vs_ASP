%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p2,t4,a5).
ptarcb(p3,t0,a0,a1).
ptarc(p4,t2,a4).
ptarc(p5,t3,a0).
ptarc(p7,t5,a4).
ptarc(p8,t6,a0).
ptarc(p9,t7,a0).
tparcb(t0,p3,a0,a1).
tparc(t1,p8,a0).
tparc(t2,p7,a4).
tparc(t3,p4,a0).
tparc(t4,p6,a5).
tparc(t5,p2,a4).
tparc(t6,p5,a0).
tparc(t7,p1,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a3,0).
holds(p2,a5,0).
holds(p4,a4,0).
holdsbonds(p3,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
