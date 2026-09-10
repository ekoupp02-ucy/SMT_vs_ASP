%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a4).
ptarc(p0,t4,a5).
ptarc(p0,t7,a1).
ptarc(p2,t0,a5).
ptarc(p2,t0,a4).
ptarc(p2,t0,a1).
ptarc(p2,t0,a6).
ptarcb(p2,t0,a0,a7).
ptarc(p3,t2,a7).
ptarcb(p5,t5,a1,a5).
ptarc(p8,t6,a7).
ptarc(p9,t1,a7).
tparcb(t0,p8,a0,a7).
tparc(t0,p1,a4).
tparc(t0,p7,a6).
tparcb(t0,p6,a1,a5).
tparc(t1,p3,a7).
tparc(t2,p2,a7).
tparc(t3,p3,a4).
tparc(t4,p3,a5).
tparcb(t5,p4,a1,a5).
tparc(t6,p5,a7).
tparc(t7,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p2,a6,0).
holdsbonds(p2,a0,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
