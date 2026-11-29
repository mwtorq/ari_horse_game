import SceneKit
import UIKit

/// Soft HT SoftAgaricusCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAgaricusCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAgaBlooms(on: root)
        addAgaStems(on: root)
        addAgaLeaves(on: root)
        addAgaBees(on: root)
        addAgaDew(on: root)
        addAgaGrass(on: root)
        addAgaButterfly(on: root)
        addAgaStone(on: root)
        addAgaSoil(on: root)
        addAgaCloth(on: root)
        addAgaBase(on: root)
        addAgaShadow(on: root)
        polishSoftAgaricusCrestMaterials(on: root)
    }

    private static func addAgaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAgaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAgaBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAgaricusCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAgaStems(on root: SCNNode) {
        if root.childNode(withName: "htAgaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAgaStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAgaricusCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAgaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAgaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAgaLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAgaricusCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAgaBees(on root: SCNNode) {
        if root.childNode(withName: "htAgaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAgaBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAgaricusCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAgaDew(on root: SCNNode) {
        if root.childNode(withName: "htAgaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAgaDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAgaricusCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAgaGrass(on root: SCNNode) {
        if root.childNode(withName: "htAgaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAgaGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAgaricusCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAgaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAgaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAgaButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAgaricusCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAgaStone(on root: SCNNode) {
        if root.childNode(withName: "htAgaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAgaStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAgaricusCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAgaSoil(on root: SCNNode) {
        if root.childNode(withName: "htAgaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAgaSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAgaricusCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAgaCloth(on root: SCNNode) {
        if root.childNode(withName: "htAgaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAgaCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAgaricusCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAgaBase(on root: SCNNode) {
        if root.childNode(withName: "htAgaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAgaBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAgaricusCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAgaShadow(on root: SCNNode) {
        if root.childNode(withName: "htAgaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAgaShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAgaricusCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAgaricusCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
