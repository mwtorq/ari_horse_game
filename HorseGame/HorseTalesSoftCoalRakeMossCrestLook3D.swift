import SceneKit
import UIKit

/// Soft HT SoftCoalRakeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoalRakeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCDKBlooms(on: root)
        addCDKStems(on: root)
        addCDKLeaves(on: root)
        addCDKBees(on: root)
        addCDKDew(on: root)
        addCDKGrass(on: root)
        addCDKButterfly(on: root)
        addCDKStone(on: root)
        addCDKSoil(on: root)
        addCDKCloth(on: root)
        addCDKBase(on: root)
        addCDKShadow(on: root)
        polishSoftCoalRakeMossCrestMaterials(on: root)
    }

    private static func addCDKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCDKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoalRakeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDKStems(on root: SCNNode) {
        if root.childNode(withName: "htCDKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoalRakeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCDKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoalRakeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCDKBees(on root: SCNNode) {
        if root.childNode(withName: "htCDKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoalRakeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDKDew(on root: SCNNode) {
        if root.childNode(withName: "htCDKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoalRakeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCDKGrass(on root: SCNNode) {
        if root.childNode(withName: "htCDKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoalRakeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCDKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCDKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoalRakeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDKStone(on root: SCNNode) {
        if root.childNode(withName: "htCDKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoalRakeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDKSoil(on root: SCNNode) {
        if root.childNode(withName: "htCDKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCoalRakeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDKCloth(on root: SCNNode) {
        if root.childNode(withName: "htCDKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCoalRakeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDKBase(on root: SCNNode) {
        if root.childNode(withName: "htCDKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCoalRakeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDKShadow(on root: SCNNode) {
        if root.childNode(withName: "htCDKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCoalRakeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoalRakeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
