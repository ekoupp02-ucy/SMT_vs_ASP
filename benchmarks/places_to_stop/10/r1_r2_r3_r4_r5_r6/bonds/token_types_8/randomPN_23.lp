%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a0).
ptarc(p2,t6,a6).
ptarc(p3,t0,a6).
ptarc(p4,t3,a0).
ptarc(p5,t5,a0).
ptarc(p8,t2,a0).
ptarc(p9,t1,a3).
ptarc(p9,t1,a4).
ptarc(p9,t1,a1).
ptarcb(p9,t1,a0,a5).
tparc(t0,p2,a6).
tparc(t1,p1,a3).
tparc(t1,p7,a4).
tparcb(t1,p6,a0,a5).
tparcb(t1,p6,a0,a1).
tparc(t2,p4,a0).
tparc(t3,p3,a0).
tparc(t4,p5,a0).
tparc(t5,p8,a0).
tparc(t6,p9,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a7,0).
holds(p2,a6,0).
holds(p9,a1,0).
holds(p9,a3,0).
holds(p9,a4,0).
holdsbonds(p9,a0,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
