import SceneKit
import UIKit

/// Soft HT SoftCapercaillieLekMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapercaillieLekMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBNNBlooms(on: root)
        addBNNStems(on: root)
        addBNNLeaves(on: root)
        addBNNBees(on: root)
        addBNNDew(on: root)
        addBNNGrass(on: root)
        addBNNButterfly(on: root)
        addBNNStone(on: root)
        addBNNSoil(on: root)
        addBNNCloth(on: root)
        addBNNBase(on: root)
        addBNNShadow(on: root)
        polishSoftCapercaillieLekMossCrestMaterials(on: root)
    }

    private static func addBNNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBNNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapercaillieLekMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNNStems(on root: SCNNode) {
        if root.childNode(withName: "htBNNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapercaillieLekMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBNNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapercaillieLekMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBNNBees(on root: SCNNode) {
        if root.childNode(withName: "htBNNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapercaillieLekMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNNDew(on root: SCNNode) {
        if root.childNode(withName: "htBNNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapercaillieLekMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBNNGrass(on root: SCNNode) {
        if root.childNode(withName: "htBNNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapercaillieLekMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBNNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBNNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapercaillieLekMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNNStone(on root: SCNNode) {
        if root.childNode(withName: "htBNNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapercaillieLekMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNNSoil(on root: SCNNode) {
        if root.childNode(withName: "htBNNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCapercaillieLekMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNNCloth(on root: SCNNode) {
        if root.childNode(withName: "htBNNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCapercaillieLekMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNNBase(on root: SCNNode) {
        if root.childNode(withName: "htBNNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCapercaillieLekMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNNShadow(on root: SCNNode) {
        if root.childNode(withName: "htBNNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCapercaillieLekMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapercaillieLekMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
