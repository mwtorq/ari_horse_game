import SceneKit
import UIKit

/// Soft HT SoftPigeonPenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPigeonPenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBOKBlooms(on: root)
        addBOKStems(on: root)
        addBOKLeaves(on: root)
        addBOKBees(on: root)
        addBOKDew(on: root)
        addBOKGrass(on: root)
        addBOKButterfly(on: root)
        addBOKStone(on: root)
        addBOKSoil(on: root)
        addBOKCloth(on: root)
        addBOKBase(on: root)
        addBOKShadow(on: root)
        polishSoftPigeonPenMossCrestMaterials(on: root)
    }

    private static func addBOKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBOKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPigeonPenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOKStems(on root: SCNNode) {
        if root.childNode(withName: "htBOKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPigeonPenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBOKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPigeonPenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBOKBees(on root: SCNNode) {
        if root.childNode(withName: "htBOKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPigeonPenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOKDew(on root: SCNNode) {
        if root.childNode(withName: "htBOKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPigeonPenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBOKGrass(on root: SCNNode) {
        if root.childNode(withName: "htBOKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPigeonPenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBOKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBOKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPigeonPenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOKStone(on root: SCNNode) {
        if root.childNode(withName: "htBOKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPigeonPenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOKSoil(on root: SCNNode) {
        if root.childNode(withName: "htBOKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPigeonPenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOKCloth(on root: SCNNode) {
        if root.childNode(withName: "htBOKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPigeonPenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOKBase(on root: SCNNode) {
        if root.childNode(withName: "htBOKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPigeonPenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOKShadow(on root: SCNNode) {
        if root.childNode(withName: "htBOKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPigeonPenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPigeonPenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
