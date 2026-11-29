import SceneKit
import UIKit

/// Soft HT SoftPineNutRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPineNutRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addALKBlooms(on: root)
        addALKStems(on: root)
        addALKLeaves(on: root)
        addALKBees(on: root)
        addALKDew(on: root)
        addALKGrass(on: root)
        addALKButterfly(on: root)
        addALKStone(on: root)
        addALKSoil(on: root)
        addALKCloth(on: root)
        addALKBase(on: root)
        addALKShadow(on: root)
        polishSoftPineNutRowMossCrestMaterials(on: root)
    }

    private static func addALKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htALKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALKBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPineNutRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALKStems(on root: SCNNode) {
        if root.childNode(withName: "htALKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALKStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPineNutRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htALKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALKLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPineNutRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addALKBees(on root: SCNNode) {
        if root.childNode(withName: "htALKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALKBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPineNutRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALKDew(on root: SCNNode) {
        if root.childNode(withName: "htALKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALKDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPineNutRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addALKGrass(on root: SCNNode) {
        if root.childNode(withName: "htALKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALKGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPineNutRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addALKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htALKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALKButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPineNutRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALKStone(on root: SCNNode) {
        if root.childNode(withName: "htALKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALKStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPineNutRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALKSoil(on root: SCNNode) {
        if root.childNode(withName: "htALKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALKSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPineNutRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALKCloth(on root: SCNNode) {
        if root.childNode(withName: "htALKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALKCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPineNutRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALKBase(on root: SCNNode) {
        if root.childNode(withName: "htALKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALKBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPineNutRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALKShadow(on root: SCNNode) {
        if root.childNode(withName: "htALKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALKShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPineNutRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPineNutRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
