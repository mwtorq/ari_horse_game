import SceneKit
import UIKit

/// Soft HT SoftCucumberRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCucumberRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAJKBlooms(on: root)
        addAJKStems(on: root)
        addAJKLeaves(on: root)
        addAJKBees(on: root)
        addAJKDew(on: root)
        addAJKGrass(on: root)
        addAJKButterfly(on: root)
        addAJKStone(on: root)
        addAJKSoil(on: root)
        addAJKCloth(on: root)
        addAJKBase(on: root)
        addAJKShadow(on: root)
        polishSoftCucumberRowMossCrestMaterials(on: root)
    }

    private static func addAJKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAJKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJKBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCucumberRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJKStems(on root: SCNNode) {
        if root.childNode(withName: "htAJKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJKStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCucumberRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAJKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJKLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCucumberRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAJKBees(on root: SCNNode) {
        if root.childNode(withName: "htAJKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJKBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCucumberRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJKDew(on root: SCNNode) {
        if root.childNode(withName: "htAJKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJKDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCucumberRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAJKGrass(on root: SCNNode) {
        if root.childNode(withName: "htAJKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJKGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCucumberRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAJKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAJKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJKButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCucumberRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJKStone(on root: SCNNode) {
        if root.childNode(withName: "htAJKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJKStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCucumberRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJKSoil(on root: SCNNode) {
        if root.childNode(withName: "htAJKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJKSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCucumberRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJKCloth(on root: SCNNode) {
        if root.childNode(withName: "htAJKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJKCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCucumberRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJKBase(on root: SCNNode) {
        if root.childNode(withName: "htAJKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJKBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCucumberRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJKShadow(on root: SCNNode) {
        if root.childNode(withName: "htAJKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJKShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCucumberRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCucumberRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
