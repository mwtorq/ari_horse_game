import SceneKit
import UIKit

/// Soft HT SoftSucceedHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSucceedHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFDZBlooms(on: root)
        addFDZStems(on: root)
        addFDZLeaves(on: root)
        addFDZBees(on: root)
        addFDZDew(on: root)
        addFDZGrass(on: root)
        addFDZButterfly(on: root)
        addFDZStone(on: root)
        addFDZSoil(on: root)
        addFDZCloth(on: root)
        addFDZBase(on: root)
        addFDZShadow(on: root)
        polishSoftSucceedHoofMossCrestMaterials(on: root)
    }

    private static func addFDZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFDZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSucceedHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDZStems(on root: SCNNode) {
        if root.childNode(withName: "htFDZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSucceedHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFDZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSucceedHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFDZBees(on root: SCNNode) {
        if root.childNode(withName: "htFDZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSucceedHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDZDew(on root: SCNNode) {
        if root.childNode(withName: "htFDZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSucceedHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFDZGrass(on root: SCNNode) {
        if root.childNode(withName: "htFDZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSucceedHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFDZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFDZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSucceedHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDZStone(on root: SCNNode) {
        if root.childNode(withName: "htFDZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSucceedHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDZSoil(on root: SCNNode) {
        if root.childNode(withName: "htFDZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSucceedHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDZCloth(on root: SCNNode) {
        if root.childNode(withName: "htFDZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSucceedHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDZBase(on root: SCNNode) {
        if root.childNode(withName: "htFDZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSucceedHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDZShadow(on root: SCNNode) {
        if root.childNode(withName: "htFDZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSucceedHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSucceedHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
