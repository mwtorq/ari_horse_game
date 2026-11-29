import SceneKit
import UIKit

/// Soft HT SoftCupPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJCYBlooms(on: root)
        addJCYStems(on: root)
        addJCYLeaves(on: root)
        addJCYBees(on: root)
        addJCYDew(on: root)
        addJCYGrass(on: root)
        addJCYButterfly(on: root)
        addJCYStone(on: root)
        addJCYSoil(on: root)
        addJCYCloth(on: root)
        addJCYBase(on: root)
        addJCYShadow(on: root)
        polishSoftCupPegBarnMossCrestMaterials(on: root)
    }

    private static func addJCYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJCYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCYStems(on root: SCNNode) {
        if root.childNode(withName: "htJCYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJCYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJCYBees(on root: SCNNode) {
        if root.childNode(withName: "htJCYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCYDew(on root: SCNNode) {
        if root.childNode(withName: "htJCYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJCYGrass(on root: SCNNode) {
        if root.childNode(withName: "htJCYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJCYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJCYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCYStone(on root: SCNNode) {
        if root.childNode(withName: "htJCYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCYSoil(on root: SCNNode) {
        if root.childNode(withName: "htJCYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCupPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCYCloth(on root: SCNNode) {
        if root.childNode(withName: "htJCYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCupPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCYBase(on root: SCNNode) {
        if root.childNode(withName: "htJCYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCupPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCYShadow(on root: SCNNode) {
        if root.childNode(withName: "htJCYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCupPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
