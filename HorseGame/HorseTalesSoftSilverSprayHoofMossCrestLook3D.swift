import SceneKit
import UIKit

/// Soft HT SoftSilverSprayHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSilverSprayHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFDHBlooms(on: root)
        addFDHStems(on: root)
        addFDHLeaves(on: root)
        addFDHBees(on: root)
        addFDHDew(on: root)
        addFDHGrass(on: root)
        addFDHButterfly(on: root)
        addFDHStone(on: root)
        addFDHSoil(on: root)
        addFDHCloth(on: root)
        addFDHBase(on: root)
        addFDHShadow(on: root)
        polishSoftSilverSprayHoofMossCrestMaterials(on: root)
    }

    private static func addFDHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFDHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSilverSprayHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDHStems(on root: SCNNode) {
        if root.childNode(withName: "htFDHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSilverSprayHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFDHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSilverSprayHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFDHBees(on root: SCNNode) {
        if root.childNode(withName: "htFDHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSilverSprayHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDHDew(on root: SCNNode) {
        if root.childNode(withName: "htFDHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSilverSprayHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFDHGrass(on root: SCNNode) {
        if root.childNode(withName: "htFDHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSilverSprayHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFDHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFDHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSilverSprayHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDHStone(on root: SCNNode) {
        if root.childNode(withName: "htFDHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSilverSprayHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDHSoil(on root: SCNNode) {
        if root.childNode(withName: "htFDHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSilverSprayHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDHCloth(on root: SCNNode) {
        if root.childNode(withName: "htFDHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSilverSprayHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDHBase(on root: SCNNode) {
        if root.childNode(withName: "htFDHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSilverSprayHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDHShadow(on root: SCNNode) {
        if root.childNode(withName: "htFDHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSilverSprayHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSilverSprayHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
