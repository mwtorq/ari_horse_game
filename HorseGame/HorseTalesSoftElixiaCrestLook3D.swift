import SceneKit
import UIKit

/// Soft HT SoftElixiaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftElixiaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHmiBlooms(on: root)
        addHmiStems(on: root)
        addHmiLeaves(on: root)
        addHmiBees(on: root)
        addHmiDew(on: root)
        addHmiGrass(on: root)
        addHmiButterfly(on: root)
        addHmiStone(on: root)
        addHmiSoil(on: root)
        addHmiCloth(on: root)
        addHmiBase(on: root)
        addHmiShadow(on: root)
        polishSoftElixiaCrestMaterials(on: root)
    }

    private static func addHmiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHmiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softElixiaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmiStems(on root: SCNNode) {
        if root.childNode(withName: "htHmiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softElixiaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHmiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHmiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softElixiaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHmiBees(on root: SCNNode) {
        if root.childNode(withName: "htHmiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softElixiaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmiDew(on root: SCNNode) {
        if root.childNode(withName: "htHmiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softElixiaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHmiGrass(on root: SCNNode) {
        if root.childNode(withName: "htHmiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softElixiaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHmiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHmiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softElixiaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmiStone(on root: SCNNode) {
        if root.childNode(withName: "htHmiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softElixiaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHmiSoil(on root: SCNNode) {
        if root.childNode(withName: "htHmiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softElixiaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmiCloth(on root: SCNNode) {
        if root.childNode(withName: "htHmiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softElixiaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmiBase(on root: SCNNode) {
        if root.childNode(withName: "htHmiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softElixiaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmiShadow(on root: SCNNode) {
        if root.childNode(withName: "htHmiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softElixiaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftElixiaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
