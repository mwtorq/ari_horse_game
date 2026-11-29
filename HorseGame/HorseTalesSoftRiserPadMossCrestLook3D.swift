import SceneKit
import UIKit

/// Soft HT SoftRiserPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRiserPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBDBBlooms(on: root)
        addBDBStems(on: root)
        addBDBLeaves(on: root)
        addBDBBees(on: root)
        addBDBDew(on: root)
        addBDBGrass(on: root)
        addBDBButterfly(on: root)
        addBDBStone(on: root)
        addBDBSoil(on: root)
        addBDBCloth(on: root)
        addBDBBase(on: root)
        addBDBShadow(on: root)
        polishSoftRiserPadMossCrestMaterials(on: root)
    }

    private static func addBDBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBDBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRiserPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDBStems(on root: SCNNode) {
        if root.childNode(withName: "htBDBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRiserPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBDBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRiserPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBDBBees(on root: SCNNode) {
        if root.childNode(withName: "htBDBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRiserPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDBDew(on root: SCNNode) {
        if root.childNode(withName: "htBDBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRiserPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBDBGrass(on root: SCNNode) {
        if root.childNode(withName: "htBDBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRiserPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBDBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBDBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRiserPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDBStone(on root: SCNNode) {
        if root.childNode(withName: "htBDBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRiserPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDBSoil(on root: SCNNode) {
        if root.childNode(withName: "htBDBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRiserPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDBCloth(on root: SCNNode) {
        if root.childNode(withName: "htBDBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRiserPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDBBase(on root: SCNNode) {
        if root.childNode(withName: "htBDBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRiserPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDBShadow(on root: SCNNode) {
        if root.childNode(withName: "htBDBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRiserPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRiserPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
