import SceneKit
import UIKit

/// Soft HT SoftWreathPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJFKBlooms(on: root)
        addJFKStems(on: root)
        addJFKLeaves(on: root)
        addJFKBees(on: root)
        addJFKDew(on: root)
        addJFKGrass(on: root)
        addJFKButterfly(on: root)
        addJFKStone(on: root)
        addJFKSoil(on: root)
        addJFKCloth(on: root)
        addJFKBase(on: root)
        addJFKShadow(on: root)
        polishSoftWreathPegBarnMossCrestMaterials(on: root)
    }

    private static func addJFKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJFKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFKStems(on root: SCNNode) {
        if root.childNode(withName: "htJFKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJFKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJFKBees(on root: SCNNode) {
        if root.childNode(withName: "htJFKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFKDew(on root: SCNNode) {
        if root.childNode(withName: "htJFKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJFKGrass(on root: SCNNode) {
        if root.childNode(withName: "htJFKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJFKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJFKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFKStone(on root: SCNNode) {
        if root.childNode(withName: "htJFKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFKSoil(on root: SCNNode) {
        if root.childNode(withName: "htJFKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWreathPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFKCloth(on root: SCNNode) {
        if root.childNode(withName: "htJFKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWreathPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFKBase(on root: SCNNode) {
        if root.childNode(withName: "htJFKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWreathPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFKShadow(on root: SCNNode) {
        if root.childNode(withName: "htJFKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWreathPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
