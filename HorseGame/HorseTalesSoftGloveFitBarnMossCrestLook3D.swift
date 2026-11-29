import SceneKit
import UIKit

/// Soft HT SoftGloveFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIEKBlooms(on: root)
        addIEKStems(on: root)
        addIEKLeaves(on: root)
        addIEKBees(on: root)
        addIEKDew(on: root)
        addIEKGrass(on: root)
        addIEKButterfly(on: root)
        addIEKStone(on: root)
        addIEKSoil(on: root)
        addIEKCloth(on: root)
        addIEKBase(on: root)
        addIEKShadow(on: root)
        polishSoftGloveFitBarnMossCrestMaterials(on: root)
    }

    private static func addIEKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIEKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEKStems(on root: SCNNode) {
        if root.childNode(withName: "htIEKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIEKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIEKBees(on root: SCNNode) {
        if root.childNode(withName: "htIEKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEKDew(on root: SCNNode) {
        if root.childNode(withName: "htIEKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIEKGrass(on root: SCNNode) {
        if root.childNode(withName: "htIEKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIEKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIEKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEKStone(on root: SCNNode) {
        if root.childNode(withName: "htIEKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEKSoil(on root: SCNNode) {
        if root.childNode(withName: "htIEKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGloveFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEKCloth(on root: SCNNode) {
        if root.childNode(withName: "htIEKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGloveFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEKBase(on root: SCNNode) {
        if root.childNode(withName: "htIEKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGloveFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEKShadow(on root: SCNNode) {
        if root.childNode(withName: "htIEKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGloveFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
