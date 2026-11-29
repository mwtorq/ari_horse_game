import SceneKit
import UIKit

/// Soft HT SoftQuiltWrapHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuiltWrapHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFBKBlooms(on: root)
        addFBKStems(on: root)
        addFBKLeaves(on: root)
        addFBKBees(on: root)
        addFBKDew(on: root)
        addFBKGrass(on: root)
        addFBKButterfly(on: root)
        addFBKStone(on: root)
        addFBKSoil(on: root)
        addFBKCloth(on: root)
        addFBKBase(on: root)
        addFBKShadow(on: root)
        polishSoftQuiltWrapHoofMossCrestMaterials(on: root)
    }

    private static func addFBKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFBKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuiltWrapHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBKStems(on root: SCNNode) {
        if root.childNode(withName: "htFBKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuiltWrapHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFBKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuiltWrapHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFBKBees(on root: SCNNode) {
        if root.childNode(withName: "htFBKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuiltWrapHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBKDew(on root: SCNNode) {
        if root.childNode(withName: "htFBKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuiltWrapHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFBKGrass(on root: SCNNode) {
        if root.childNode(withName: "htFBKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuiltWrapHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFBKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFBKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuiltWrapHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBKStone(on root: SCNNode) {
        if root.childNode(withName: "htFBKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuiltWrapHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBKSoil(on root: SCNNode) {
        if root.childNode(withName: "htFBKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softQuiltWrapHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBKCloth(on root: SCNNode) {
        if root.childNode(withName: "htFBKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softQuiltWrapHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBKBase(on root: SCNNode) {
        if root.childNode(withName: "htFBKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softQuiltWrapHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBKShadow(on root: SCNNode) {
        if root.childNode(withName: "htFBKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softQuiltWrapHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuiltWrapHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
