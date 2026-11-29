import SceneKit
import UIKit

/// Soft HT SoftMedLogBookShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedLogBookShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGBNBlooms(on: root)
        addGBNStems(on: root)
        addGBNLeaves(on: root)
        addGBNBees(on: root)
        addGBNDew(on: root)
        addGBNGrass(on: root)
        addGBNButterfly(on: root)
        addGBNStone(on: root)
        addGBNSoil(on: root)
        addGBNCloth(on: root)
        addGBNBase(on: root)
        addGBNShadow(on: root)
        polishSoftMedLogBookShowMossCrestMaterials(on: root)
    }

    private static func addGBNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGBNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedLogBookShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBNStems(on root: SCNNode) {
        if root.childNode(withName: "htGBNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedLogBookShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGBNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedLogBookShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGBNBees(on root: SCNNode) {
        if root.childNode(withName: "htGBNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedLogBookShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBNDew(on root: SCNNode) {
        if root.childNode(withName: "htGBNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedLogBookShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGBNGrass(on root: SCNNode) {
        if root.childNode(withName: "htGBNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedLogBookShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGBNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGBNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedLogBookShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBNStone(on root: SCNNode) {
        if root.childNode(withName: "htGBNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedLogBookShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBNSoil(on root: SCNNode) {
        if root.childNode(withName: "htGBNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMedLogBookShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBNCloth(on root: SCNNode) {
        if root.childNode(withName: "htGBNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMedLogBookShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBNBase(on root: SCNNode) {
        if root.childNode(withName: "htGBNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMedLogBookShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBNShadow(on root: SCNNode) {
        if root.childNode(withName: "htGBNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMedLogBookShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedLogBookShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
