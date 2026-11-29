import SceneKit
import UIKit

/// Soft HT SoftCrownPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJGQBlooms(on: root)
        addJGQStems(on: root)
        addJGQLeaves(on: root)
        addJGQBees(on: root)
        addJGQDew(on: root)
        addJGQGrass(on: root)
        addJGQButterfly(on: root)
        addJGQStone(on: root)
        addJGQSoil(on: root)
        addJGQCloth(on: root)
        addJGQBase(on: root)
        addJGQShadow(on: root)
        polishSoftCrownPegBarnMossCrestMaterials(on: root)
    }

    private static func addJGQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJGQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGQStems(on root: SCNNode) {
        if root.childNode(withName: "htJGQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJGQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJGQBees(on root: SCNNode) {
        if root.childNode(withName: "htJGQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGQDew(on root: SCNNode) {
        if root.childNode(withName: "htJGQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJGQGrass(on root: SCNNode) {
        if root.childNode(withName: "htJGQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJGQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJGQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGQStone(on root: SCNNode) {
        if root.childNode(withName: "htJGQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGQSoil(on root: SCNNode) {
        if root.childNode(withName: "htJGQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrownPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGQCloth(on root: SCNNode) {
        if root.childNode(withName: "htJGQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrownPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGQBase(on root: SCNNode) {
        if root.childNode(withName: "htJGQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrownPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGQShadow(on root: SCNNode) {
        if root.childNode(withName: "htJGQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrownPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
