import SceneKit
import UIKit

/// Soft HT SoftRidingHatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRidingHatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBEVBlooms(on: root)
        addBEVStems(on: root)
        addBEVLeaves(on: root)
        addBEVBees(on: root)
        addBEVDew(on: root)
        addBEVGrass(on: root)
        addBEVButterfly(on: root)
        addBEVStone(on: root)
        addBEVSoil(on: root)
        addBEVCloth(on: root)
        addBEVBase(on: root)
        addBEVShadow(on: root)
        polishSoftRidingHatMossCrestMaterials(on: root)
    }

    private static func addBEVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBEVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRidingHatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEVStems(on root: SCNNode) {
        if root.childNode(withName: "htBEVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRidingHatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBEVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRidingHatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBEVBees(on root: SCNNode) {
        if root.childNode(withName: "htBEVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRidingHatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEVDew(on root: SCNNode) {
        if root.childNode(withName: "htBEVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRidingHatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBEVGrass(on root: SCNNode) {
        if root.childNode(withName: "htBEVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRidingHatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBEVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBEVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRidingHatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEVStone(on root: SCNNode) {
        if root.childNode(withName: "htBEVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRidingHatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEVSoil(on root: SCNNode) {
        if root.childNode(withName: "htBEVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRidingHatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEVCloth(on root: SCNNode) {
        if root.childNode(withName: "htBEVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRidingHatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEVBase(on root: SCNNode) {
        if root.childNode(withName: "htBEVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRidingHatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEVShadow(on root: SCNNode) {
        if root.childNode(withName: "htBEVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRidingHatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRidingHatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
