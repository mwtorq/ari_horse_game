import SceneKit
import UIKit

/// Soft HT SoftHeronWadeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeronWadeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJtaBlooms(on: root)
        addJtaStems(on: root)
        addJtaLeaves(on: root)
        addJtaBees(on: root)
        addJtaDew(on: root)
        addJtaGrass(on: root)
        addJtaButterfly(on: root)
        addJtaStone(on: root)
        addJtaSoil(on: root)
        addJtaCloth(on: root)
        addJtaBase(on: root)
        addJtaShadow(on: root)
        polishSoftHeronWadeMossCrestMaterials(on: root)
    }

    private static func addJtaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJtaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtaBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeronWadeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJtaStems(on root: SCNNode) {
        if root.childNode(withName: "htJtaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtaStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeronWadeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJtaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJtaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtaLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeronWadeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJtaBees(on root: SCNNode) {
        if root.childNode(withName: "htJtaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtaBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeronWadeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJtaDew(on root: SCNNode) {
        if root.childNode(withName: "htJtaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtaDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeronWadeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJtaGrass(on root: SCNNode) {
        if root.childNode(withName: "htJtaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtaGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeronWadeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJtaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJtaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtaButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeronWadeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJtaStone(on root: SCNNode) {
        if root.childNode(withName: "htJtaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtaStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeronWadeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJtaSoil(on root: SCNNode) {
        if root.childNode(withName: "htJtaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtaSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHeronWadeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJtaCloth(on root: SCNNode) {
        if root.childNode(withName: "htJtaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtaCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHeronWadeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJtaBase(on root: SCNNode) {
        if root.childNode(withName: "htJtaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtaBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHeronWadeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJtaShadow(on root: SCNNode) {
        if root.childNode(withName: "htJtaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJtaShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHeronWadeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeronWadeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
