%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a0).
ptarcb(p2,t1,a0,a1).
ptarc(p4,t0,a1).
ptarc(p5,t2,a1).
ptarc(p5,t2,a0).
ptarc(p6,t0,a0).
ptarc(p7,t4,a0).
ptarc(p9,t3,a1).
tparc(t0,p2,a0).
tparc(t0,p3,a1).
tparcb(t1,p8,a0,a1).
tparc(t2,p6,a1).
tparc(t2,p6,a0).
tparc(t3,p5,a1).
tparc(t4,p4,a0).
tparc(t5,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p2,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
