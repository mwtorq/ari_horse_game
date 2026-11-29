import SceneKit
import UIKit

/// Soft HT SoftSpurPrinceBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurPrinceBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFLKBlooms(on: root)
        addFLKStems(on: root)
        addFLKLeaves(on: root)
        addFLKBees(on: root)
        addFLKDew(on: root)
        addFLKGrass(on: root)
        addFLKButterfly(on: root)
        addFLKStone(on: root)
        addFLKSoil(on: root)
        addFLKCloth(on: root)
        addFLKBase(on: root)
        addFLKShadow(on: root)
        polishSoftSpurPrinceBarnMossCrestMaterials(on: root)
    }

    private static func addFLKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFLKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurPrinceBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLKStems(on root: SCNNode) {
        if root.childNode(withName: "htFLKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurPrinceBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFLKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurPrinceBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFLKBees(on root: SCNNode) {
        if root.childNode(withName: "htFLKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurPrinceBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLKDew(on root: SCNNode) {
        if root.childNode(withName: "htFLKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurPrinceBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFLKGrass(on root: SCNNode) {
        if root.childNode(withName: "htFLKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurPrinceBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFLKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFLKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurPrinceBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLKStone(on root: SCNNode) {
        if root.childNode(withName: "htFLKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurPrinceBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLKSoil(on root: SCNNode) {
        if root.childNode(withName: "htFLKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpurPrinceBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLKCloth(on root: SCNNode) {
        if root.childNode(withName: "htFLKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpurPrinceBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLKBase(on root: SCNNode) {
        if root.childNode(withName: "htFLKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpurPrinceBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLKShadow(on root: SCNNode) {
        if root.childNode(withName: "htFLKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpurPrinceBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurPrinceBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
