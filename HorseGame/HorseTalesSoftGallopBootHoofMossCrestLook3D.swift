import SceneKit
import UIKit

/// Soft HT SoftGallopBootHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGallopBootHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFCNBlooms(on: root)
        addFCNStems(on: root)
        addFCNLeaves(on: root)
        addFCNBees(on: root)
        addFCNDew(on: root)
        addFCNGrass(on: root)
        addFCNButterfly(on: root)
        addFCNStone(on: root)
        addFCNSoil(on: root)
        addFCNCloth(on: root)
        addFCNBase(on: root)
        addFCNShadow(on: root)
        polishSoftGallopBootHoofMossCrestMaterials(on: root)
    }

    private static func addFCNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFCNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGallopBootHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCNStems(on root: SCNNode) {
        if root.childNode(withName: "htFCNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGallopBootHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFCNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGallopBootHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFCNBees(on root: SCNNode) {
        if root.childNode(withName: "htFCNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGallopBootHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCNDew(on root: SCNNode) {
        if root.childNode(withName: "htFCNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGallopBootHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFCNGrass(on root: SCNNode) {
        if root.childNode(withName: "htFCNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGallopBootHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFCNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFCNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGallopBootHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCNStone(on root: SCNNode) {
        if root.childNode(withName: "htFCNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGallopBootHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCNSoil(on root: SCNNode) {
        if root.childNode(withName: "htFCNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGallopBootHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCNCloth(on root: SCNNode) {
        if root.childNode(withName: "htFCNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGallopBootHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCNBase(on root: SCNNode) {
        if root.childNode(withName: "htFCNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGallopBootHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCNShadow(on root: SCNNode) {
        if root.childNode(withName: "htFCNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGallopBootHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGallopBootHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
