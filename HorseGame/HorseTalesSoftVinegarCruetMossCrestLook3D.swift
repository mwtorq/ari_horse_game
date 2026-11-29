import SceneKit
import UIKit

/// Soft HT SoftVinegarCruetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVinegarCruetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDUNBlooms(on: root)
        addDUNStems(on: root)
        addDUNLeaves(on: root)
        addDUNBees(on: root)
        addDUNDew(on: root)
        addDUNGrass(on: root)
        addDUNButterfly(on: root)
        addDUNStone(on: root)
        addDUNSoil(on: root)
        addDUNCloth(on: root)
        addDUNBase(on: root)
        addDUNShadow(on: root)
        polishSoftVinegarCruetMossCrestMaterials(on: root)
    }

    private static func addDUNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDUNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softVinegarCruetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUNStems(on root: SCNNode) {
        if root.childNode(withName: "htDUNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softVinegarCruetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDUNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softVinegarCruetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDUNBees(on root: SCNNode) {
        if root.childNode(withName: "htDUNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softVinegarCruetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUNDew(on root: SCNNode) {
        if root.childNode(withName: "htDUNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softVinegarCruetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDUNGrass(on root: SCNNode) {
        if root.childNode(withName: "htDUNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softVinegarCruetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDUNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDUNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softVinegarCruetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUNStone(on root: SCNNode) {
        if root.childNode(withName: "htDUNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softVinegarCruetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUNSoil(on root: SCNNode) {
        if root.childNode(withName: "htDUNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVinegarCruetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUNCloth(on root: SCNNode) {
        if root.childNode(withName: "htDUNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVinegarCruetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUNBase(on root: SCNNode) {
        if root.childNode(withName: "htDUNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVinegarCruetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUNShadow(on root: SCNNode) {
        if root.childNode(withName: "htDUNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVinegarCruetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVinegarCruetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
