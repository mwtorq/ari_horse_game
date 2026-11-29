import SceneKit
import UIKit

/// Soft HT SoftThreadNeedleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadNeedleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJZKBlooms(on: root)
        addJZKStems(on: root)
        addJZKLeaves(on: root)
        addJZKBees(on: root)
        addJZKDew(on: root)
        addJZKGrass(on: root)
        addJZKButterfly(on: root)
        addJZKStone(on: root)
        addJZKSoil(on: root)
        addJZKCloth(on: root)
        addJZKBase(on: root)
        addJZKShadow(on: root)
        polishSoftThreadNeedleMossCrestMaterials(on: root)
    }

    private static func addJZKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJZKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadNeedleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZKStems(on root: SCNNode) {
        if root.childNode(withName: "htJZKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadNeedleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJZKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadNeedleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJZKBees(on root: SCNNode) {
        if root.childNode(withName: "htJZKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadNeedleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZKDew(on root: SCNNode) {
        if root.childNode(withName: "htJZKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadNeedleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJZKGrass(on root: SCNNode) {
        if root.childNode(withName: "htJZKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadNeedleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJZKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJZKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadNeedleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZKStone(on root: SCNNode) {
        if root.childNode(withName: "htJZKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadNeedleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZKSoil(on root: SCNNode) {
        if root.childNode(withName: "htJZKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softThreadNeedleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZKCloth(on root: SCNNode) {
        if root.childNode(withName: "htJZKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softThreadNeedleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZKBase(on root: SCNNode) {
        if root.childNode(withName: "htJZKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softThreadNeedleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZKShadow(on root: SCNNode) {
        if root.childNode(withName: "htJZKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softThreadNeedleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadNeedleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
