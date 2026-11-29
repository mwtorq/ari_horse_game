import SceneKit
import UIKit

/// Soft HT SoftTailBraidBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTailBraidBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFSKBlooms(on: root)
        addFSKStems(on: root)
        addFSKLeaves(on: root)
        addFSKBees(on: root)
        addFSKDew(on: root)
        addFSKGrass(on: root)
        addFSKButterfly(on: root)
        addFSKStone(on: root)
        addFSKSoil(on: root)
        addFSKCloth(on: root)
        addFSKBase(on: root)
        addFSKShadow(on: root)
        polishSoftTailBraidBarnMossCrestMaterials(on: root)
    }

    private static func addFSKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFSKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTailBraidBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSKStems(on root: SCNNode) {
        if root.childNode(withName: "htFSKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTailBraidBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFSKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTailBraidBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFSKBees(on root: SCNNode) {
        if root.childNode(withName: "htFSKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTailBraidBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSKDew(on root: SCNNode) {
        if root.childNode(withName: "htFSKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTailBraidBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFSKGrass(on root: SCNNode) {
        if root.childNode(withName: "htFSKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTailBraidBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFSKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFSKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTailBraidBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSKStone(on root: SCNNode) {
        if root.childNode(withName: "htFSKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTailBraidBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSKSoil(on root: SCNNode) {
        if root.childNode(withName: "htFSKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTailBraidBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSKCloth(on root: SCNNode) {
        if root.childNode(withName: "htFSKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTailBraidBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSKBase(on root: SCNNode) {
        if root.childNode(withName: "htFSKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTailBraidBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSKShadow(on root: SCNNode) {
        if root.childNode(withName: "htFSKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTailBraidBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTailBraidBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
