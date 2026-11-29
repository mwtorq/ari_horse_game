import SceneKit
import UIKit

/// Soft HT SoftSpurLeftBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurLeftBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addICEBlooms(on: root)
        addICEStems(on: root)
        addICELeaves(on: root)
        addICEBees(on: root)
        addICEDew(on: root)
        addICEGrass(on: root)
        addICEButterfly(on: root)
        addICEStone(on: root)
        addICESoil(on: root)
        addICECloth(on: root)
        addICEBase(on: root)
        addICEShadow(on: root)
        polishSoftSpurLeftBarnMossCrestMaterials(on: root)
    }

    private static func addICEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htICEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurLeftBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICEStems(on root: SCNNode) {
        if root.childNode(withName: "htICEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurLeftBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICELeaves(on root: SCNNode) {
        if root.childNode(withName: "htICELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurLeftBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addICEBees(on root: SCNNode) {
        if root.childNode(withName: "htICEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurLeftBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICEDew(on root: SCNNode) {
        if root.childNode(withName: "htICEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurLeftBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addICEGrass(on root: SCNNode) {
        if root.childNode(withName: "htICEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurLeftBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addICEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htICEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurLeftBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICEStone(on root: SCNNode) {
        if root.childNode(withName: "htICEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurLeftBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICESoil(on root: SCNNode) {
        if root.childNode(withName: "htICESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpurLeftBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICECloth(on root: SCNNode) {
        if root.childNode(withName: "htICECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpurLeftBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICEBase(on root: SCNNode) {
        if root.childNode(withName: "htICEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpurLeftBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICEShadow(on root: SCNNode) {
        if root.childNode(withName: "htICEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpurLeftBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurLeftBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
