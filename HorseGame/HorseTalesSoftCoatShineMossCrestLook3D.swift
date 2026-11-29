import SceneKit
import UIKit

/// Soft HT SoftCoatShineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoatShineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBBNBlooms(on: root)
        addBBNStems(on: root)
        addBBNLeaves(on: root)
        addBBNBees(on: root)
        addBBNDew(on: root)
        addBBNGrass(on: root)
        addBBNButterfly(on: root)
        addBBNStone(on: root)
        addBBNSoil(on: root)
        addBBNCloth(on: root)
        addBBNBase(on: root)
        addBBNShadow(on: root)
        polishSoftCoatShineMossCrestMaterials(on: root)
    }

    private static func addBBNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBBNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoatShineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBNStems(on root: SCNNode) {
        if root.childNode(withName: "htBBNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoatShineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBBNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoatShineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBBNBees(on root: SCNNode) {
        if root.childNode(withName: "htBBNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoatShineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBNDew(on root: SCNNode) {
        if root.childNode(withName: "htBBNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoatShineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBBNGrass(on root: SCNNode) {
        if root.childNode(withName: "htBBNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoatShineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBBNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBBNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoatShineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBNStone(on root: SCNNode) {
        if root.childNode(withName: "htBBNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoatShineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBNSoil(on root: SCNNode) {
        if root.childNode(withName: "htBBNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoatShineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBNCloth(on root: SCNNode) {
        if root.childNode(withName: "htBBNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoatShineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBNBase(on root: SCNNode) {
        if root.childNode(withName: "htBBNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoatShineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBNShadow(on root: SCNNode) {
        if root.childNode(withName: "htBBNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoatShineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoatShineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
