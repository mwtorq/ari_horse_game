import SceneKit
import UIKit

/// Soft HT SoftRockeredShoeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRockeredShoeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCGKBlooms(on: root)
        addCGKStems(on: root)
        addCGKLeaves(on: root)
        addCGKBees(on: root)
        addCGKDew(on: root)
        addCGKGrass(on: root)
        addCGKButterfly(on: root)
        addCGKStone(on: root)
        addCGKSoil(on: root)
        addCGKCloth(on: root)
        addCGKBase(on: root)
        addCGKShadow(on: root)
        polishSoftRockeredShoeMossCrestMaterials(on: root)
    }

    private static func addCGKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCGKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGKBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRockeredShoeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGKStems(on root: SCNNode) {
        if root.childNode(withName: "htCGKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGKStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRockeredShoeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCGKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGKLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRockeredShoeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCGKBees(on root: SCNNode) {
        if root.childNode(withName: "htCGKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGKBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRockeredShoeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGKDew(on root: SCNNode) {
        if root.childNode(withName: "htCGKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGKDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRockeredShoeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCGKGrass(on root: SCNNode) {
        if root.childNode(withName: "htCGKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGKGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRockeredShoeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCGKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCGKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGKButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRockeredShoeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGKStone(on root: SCNNode) {
        if root.childNode(withName: "htCGKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGKStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRockeredShoeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGKSoil(on root: SCNNode) {
        if root.childNode(withName: "htCGKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGKSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRockeredShoeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGKCloth(on root: SCNNode) {
        if root.childNode(withName: "htCGKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGKCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRockeredShoeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGKBase(on root: SCNNode) {
        if root.childNode(withName: "htCGKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGKBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRockeredShoeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGKShadow(on root: SCNNode) {
        if root.childNode(withName: "htCGKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGKShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRockeredShoeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRockeredShoeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
