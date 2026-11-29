import SceneKit
import UIKit

/// Soft HT SoftLinimentBootHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLinimentBootHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFCKBlooms(on: root)
        addFCKStems(on: root)
        addFCKLeaves(on: root)
        addFCKBees(on: root)
        addFCKDew(on: root)
        addFCKGrass(on: root)
        addFCKButterfly(on: root)
        addFCKStone(on: root)
        addFCKSoil(on: root)
        addFCKCloth(on: root)
        addFCKBase(on: root)
        addFCKShadow(on: root)
        polishSoftLinimentBootHoofMossCrestMaterials(on: root)
    }

    private static func addFCKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFCKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLinimentBootHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCKStems(on root: SCNNode) {
        if root.childNode(withName: "htFCKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLinimentBootHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFCKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLinimentBootHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFCKBees(on root: SCNNode) {
        if root.childNode(withName: "htFCKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLinimentBootHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCKDew(on root: SCNNode) {
        if root.childNode(withName: "htFCKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLinimentBootHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFCKGrass(on root: SCNNode) {
        if root.childNode(withName: "htFCKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLinimentBootHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFCKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFCKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLinimentBootHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCKStone(on root: SCNNode) {
        if root.childNode(withName: "htFCKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLinimentBootHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCKSoil(on root: SCNNode) {
        if root.childNode(withName: "htFCKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLinimentBootHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCKCloth(on root: SCNNode) {
        if root.childNode(withName: "htFCKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLinimentBootHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCKBase(on root: SCNNode) {
        if root.childNode(withName: "htFCKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLinimentBootHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCKShadow(on root: SCNNode) {
        if root.childNode(withName: "htFCKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLinimentBootHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLinimentBootHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
