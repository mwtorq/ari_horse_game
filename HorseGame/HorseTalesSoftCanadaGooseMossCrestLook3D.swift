import SceneKit
import UIKit

/// Soft HT SoftCanadaGooseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCanadaGooseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLtaBlooms(on: root)
        addLtaStems(on: root)
        addLtaLeaves(on: root)
        addLtaBees(on: root)
        addLtaDew(on: root)
        addLtaGrass(on: root)
        addLtaButterfly(on: root)
        addLtaStone(on: root)
        addLtaSoil(on: root)
        addLtaCloth(on: root)
        addLtaBase(on: root)
        addLtaShadow(on: root)
        polishSoftCanadaGooseMossCrestMaterials(on: root)
    }

    private static func addLtaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLtaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtaBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCanadaGooseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLtaStems(on root: SCNNode) {
        if root.childNode(withName: "htLtaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtaStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCanadaGooseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLtaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLtaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtaLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCanadaGooseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLtaBees(on root: SCNNode) {
        if root.childNode(withName: "htLtaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtaBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCanadaGooseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLtaDew(on root: SCNNode) {
        if root.childNode(withName: "htLtaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtaDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCanadaGooseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLtaGrass(on root: SCNNode) {
        if root.childNode(withName: "htLtaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtaGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCanadaGooseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLtaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLtaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtaButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCanadaGooseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLtaStone(on root: SCNNode) {
        if root.childNode(withName: "htLtaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtaStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCanadaGooseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLtaSoil(on root: SCNNode) {
        if root.childNode(withName: "htLtaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtaSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCanadaGooseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLtaCloth(on root: SCNNode) {
        if root.childNode(withName: "htLtaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtaCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCanadaGooseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLtaBase(on root: SCNNode) {
        if root.childNode(withName: "htLtaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtaBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCanadaGooseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLtaShadow(on root: SCNNode) {
        if root.childNode(withName: "htLtaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtaShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCanadaGooseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCanadaGooseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
