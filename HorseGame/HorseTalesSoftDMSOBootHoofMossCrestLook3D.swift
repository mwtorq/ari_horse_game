import SceneKit
import UIKit

/// Soft HT SoftDMSOBootHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDMSOBootHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFCLBlooms(on: root)
        addFCLStems(on: root)
        addFCLLeaves(on: root)
        addFCLBees(on: root)
        addFCLDew(on: root)
        addFCLGrass(on: root)
        addFCLButterfly(on: root)
        addFCLStone(on: root)
        addFCLSoil(on: root)
        addFCLCloth(on: root)
        addFCLBase(on: root)
        addFCLShadow(on: root)
        polishSoftDMSOBootHoofMossCrestMaterials(on: root)
    }

    private static func addFCLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFCLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softDMSOBootHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCLStems(on root: SCNNode) {
        if root.childNode(withName: "htFCLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softDMSOBootHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFCLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softDMSOBootHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFCLBees(on root: SCNNode) {
        if root.childNode(withName: "htFCLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softDMSOBootHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCLDew(on root: SCNNode) {
        if root.childNode(withName: "htFCLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softDMSOBootHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFCLGrass(on root: SCNNode) {
        if root.childNode(withName: "htFCLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softDMSOBootHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFCLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFCLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softDMSOBootHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCLStone(on root: SCNNode) {
        if root.childNode(withName: "htFCLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softDMSOBootHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCLSoil(on root: SCNNode) {
        if root.childNode(withName: "htFCLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDMSOBootHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCLCloth(on root: SCNNode) {
        if root.childNode(withName: "htFCLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDMSOBootHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCLBase(on root: SCNNode) {
        if root.childNode(withName: "htFCLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDMSOBootHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCLShadow(on root: SCNNode) {
        if root.childNode(withName: "htFCLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDMSOBootHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDMSOBootHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
