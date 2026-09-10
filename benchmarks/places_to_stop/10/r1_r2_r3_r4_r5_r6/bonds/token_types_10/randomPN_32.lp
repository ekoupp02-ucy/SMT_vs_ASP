%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a0).
ptarc(p3,t1,a9).
ptarcb(p4,t0,a3,a6).
ptarc(p5,t5,a0).
ptarcb(p6,t2,a3,a6).
ptarc(p7,t6,a6).
ptarcb(p8,t4,a0,a1).
ptarc(p9,t7,a3).
tparcb(t0,p9,a3,a6).
tparc(t1,p2,a9).
tparcb(t2,p8,a3,a6).
tparc(t3,p5,a0).
tparcb(t4,p8,a0,a1).
tparc(t5,p6,a0).
tparc(t6,p1,a6).
tparc(t7,p3,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p3,a9,0).
holdsbonds(p4,a3,a6,0).
holdsbonds(p8,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
