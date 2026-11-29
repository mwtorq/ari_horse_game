import SceneKit
import UIKit

/// Soft HT SoftSheepskinBootHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSheepskinBootHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFCBBlooms(on: root)
        addFCBStems(on: root)
        addFCBLeaves(on: root)
        addFCBBees(on: root)
        addFCBDew(on: root)
        addFCBGrass(on: root)
        addFCBButterfly(on: root)
        addFCBStone(on: root)
        addFCBSoil(on: root)
        addFCBCloth(on: root)
        addFCBBase(on: root)
        addFCBShadow(on: root)
        polishSoftSheepskinBootHoofMossCrestMaterials(on: root)
    }

    private static func addFCBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFCBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSheepskinBootHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCBStems(on root: SCNNode) {
        if root.childNode(withName: "htFCBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSheepskinBootHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFCBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSheepskinBootHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFCBBees(on root: SCNNode) {
        if root.childNode(withName: "htFCBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSheepskinBootHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCBDew(on root: SCNNode) {
        if root.childNode(withName: "htFCBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSheepskinBootHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFCBGrass(on root: SCNNode) {
        if root.childNode(withName: "htFCBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSheepskinBootHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFCBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFCBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSheepskinBootHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCBStone(on root: SCNNode) {
        if root.childNode(withName: "htFCBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSheepskinBootHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCBSoil(on root: SCNNode) {
        if root.childNode(withName: "htFCBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSheepskinBootHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCBCloth(on root: SCNNode) {
        if root.childNode(withName: "htFCBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSheepskinBootHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCBBase(on root: SCNNode) {
        if root.childNode(withName: "htFCBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSheepskinBootHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCBShadow(on root: SCNNode) {
        if root.childNode(withName: "htFCBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSheepskinBootHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSheepskinBootHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
