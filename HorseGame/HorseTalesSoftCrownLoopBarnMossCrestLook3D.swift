import SceneKit
import UIKit

/// Soft HT SoftCrownLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJHDBlooms(on: root)
        addJHDStems(on: root)
        addJHDLeaves(on: root)
        addJHDBees(on: root)
        addJHDDew(on: root)
        addJHDGrass(on: root)
        addJHDButterfly(on: root)
        addJHDStone(on: root)
        addJHDSoil(on: root)
        addJHDCloth(on: root)
        addJHDBase(on: root)
        addJHDShadow(on: root)
        polishSoftCrownLoopBarnMossCrestMaterials(on: root)
    }

    private static func addJHDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJHDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHDStems(on root: SCNNode) {
        if root.childNode(withName: "htJHDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJHDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJHDBees(on root: SCNNode) {
        if root.childNode(withName: "htJHDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHDDew(on root: SCNNode) {
        if root.childNode(withName: "htJHDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJHDGrass(on root: SCNNode) {
        if root.childNode(withName: "htJHDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJHDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJHDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHDStone(on root: SCNNode) {
        if root.childNode(withName: "htJHDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHDSoil(on root: SCNNode) {
        if root.childNode(withName: "htJHDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrownLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHDCloth(on root: SCNNode) {
        if root.childNode(withName: "htJHDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrownLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHDBase(on root: SCNNode) {
        if root.childNode(withName: "htJHDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrownLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHDShadow(on root: SCNNode) {
        if root.childNode(withName: "htJHDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrownLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
