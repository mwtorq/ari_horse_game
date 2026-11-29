import SceneKit
import UIKit

/// Soft HT SoftHoofOilForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoofOilForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFANBlooms(on: root)
        addFANStems(on: root)
        addFANLeaves(on: root)
        addFANBees(on: root)
        addFANDew(on: root)
        addFANGrass(on: root)
        addFANButterfly(on: root)
        addFANStone(on: root)
        addFANSoil(on: root)
        addFANCloth(on: root)
        addFANBase(on: root)
        addFANShadow(on: root)
        polishSoftHoofOilForgeMossCrestMaterials(on: root)
    }

    private static func addFANBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFANBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFANBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoofOilForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFANStems(on root: SCNNode) {
        if root.childNode(withName: "htFANStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFANStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoofOilForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFANLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFANLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFANLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoofOilForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFANBees(on root: SCNNode) {
        if root.childNode(withName: "htFANBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFANBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoofOilForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFANDew(on root: SCNNode) {
        if root.childNode(withName: "htFANDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFANDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoofOilForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFANGrass(on root: SCNNode) {
        if root.childNode(withName: "htFANGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFANGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoofOilForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFANButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFANButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFANButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoofOilForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFANStone(on root: SCNNode) {
        if root.childNode(withName: "htFANStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFANStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoofOilForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFANSoil(on root: SCNNode) {
        if root.childNode(withName: "htFANSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFANSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoofOilForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFANCloth(on root: SCNNode) {
        if root.childNode(withName: "htFANCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFANCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoofOilForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFANBase(on root: SCNNode) {
        if root.childNode(withName: "htFANBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFANBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoofOilForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFANShadow(on root: SCNNode) {
        if root.childNode(withName: "htFANShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFANShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoofOilForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoofOilForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
