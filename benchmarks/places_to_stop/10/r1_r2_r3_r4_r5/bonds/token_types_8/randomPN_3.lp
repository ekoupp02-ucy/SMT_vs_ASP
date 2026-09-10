%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a5).
ptarc(p2,t4,a4).
ptarc(p3,t3,a5).
ptarc(p4,t5,a5).
ptarc(p5,t0,a0).
ptarc(p6,t0,a5).
ptarc(p6,t0,a4).
ptarc(p6,t0,a6).
ptarc(p7,t2,a4).
ptarcb(p7,t2,a0,a7).
tparc(t0,p1,a4).
tparc(t0,p1,a6).
tparc(t0,p8,a0).
tparc(t0,p9,a5).
tparc(t1,p3,a5).
tparcb(t2,p5,a0,a7).
tparc(t2,p2,a4).
tparc(t3,p4,a5).
tparc(t4,p6,a4).
tparc(t5,p7,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p2,a4,0).
holds(p6,a6,0).
holdsbonds(p7,a0,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
