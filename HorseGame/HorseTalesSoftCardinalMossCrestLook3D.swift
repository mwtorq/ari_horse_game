import SceneKit
import UIKit

/// Soft HT SoftCardinalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCardinalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRtaBlooms(on: root)
        addRtaStems(on: root)
        addRtaLeaves(on: root)
        addRtaBees(on: root)
        addRtaDew(on: root)
        addRtaGrass(on: root)
        addRtaButterfly(on: root)
        addRtaStone(on: root)
        addRtaSoil(on: root)
        addRtaCloth(on: root)
        addRtaBase(on: root)
        addRtaShadow(on: root)
        polishSoftCardinalMossCrestMaterials(on: root)
    }

    private static func addRtaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRtaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtaBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCardinalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRtaStems(on root: SCNNode) {
        if root.childNode(withName: "htRtaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtaStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCardinalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRtaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRtaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtaLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCardinalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRtaBees(on root: SCNNode) {
        if root.childNode(withName: "htRtaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtaBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCardinalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRtaDew(on root: SCNNode) {
        if root.childNode(withName: "htRtaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtaDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCardinalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRtaGrass(on root: SCNNode) {
        if root.childNode(withName: "htRtaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtaGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCardinalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRtaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRtaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtaButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCardinalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRtaStone(on root: SCNNode) {
        if root.childNode(withName: "htRtaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtaStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCardinalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRtaSoil(on root: SCNNode) {
        if root.childNode(withName: "htRtaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtaSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRtaCloth(on root: SCNNode) {
        if root.childNode(withName: "htRtaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtaCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRtaBase(on root: SCNNode) {
        if root.childNode(withName: "htRtaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtaBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRtaShadow(on root: SCNNode) {
        if root.childNode(withName: "htRtaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtaShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCardinalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
