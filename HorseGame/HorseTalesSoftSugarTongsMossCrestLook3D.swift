import SceneKit
import UIKit

/// Soft HT SoftSugarTongsMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSugarTongsMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJnaBlooms(on: root)
        addJnaStems(on: root)
        addJnaLeaves(on: root)
        addJnaBees(on: root)
        addJnaDew(on: root)
        addJnaGrass(on: root)
        addJnaButterfly(on: root)
        addJnaStone(on: root)
        addJnaSoil(on: root)
        addJnaCloth(on: root)
        addJnaBase(on: root)
        addJnaShadow(on: root)
        polishSoftSugarTongsMossCrestMaterials(on: root)
    }

    private static func addJnaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJnaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJnaBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSugarTongsMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJnaStems(on root: SCNNode) {
        if root.childNode(withName: "htJnaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJnaStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSugarTongsMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJnaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJnaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJnaLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSugarTongsMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJnaBees(on root: SCNNode) {
        if root.childNode(withName: "htJnaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJnaBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSugarTongsMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJnaDew(on root: SCNNode) {
        if root.childNode(withName: "htJnaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJnaDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSugarTongsMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJnaGrass(on root: SCNNode) {
        if root.childNode(withName: "htJnaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJnaGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSugarTongsMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJnaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJnaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJnaButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSugarTongsMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJnaStone(on root: SCNNode) {
        if root.childNode(withName: "htJnaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJnaStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSugarTongsMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJnaSoil(on root: SCNNode) {
        if root.childNode(withName: "htJnaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJnaSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSugarTongsMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJnaCloth(on root: SCNNode) {
        if root.childNode(withName: "htJnaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJnaCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSugarTongsMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJnaBase(on root: SCNNode) {
        if root.childNode(withName: "htJnaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJnaBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSugarTongsMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJnaShadow(on root: SCNNode) {
        if root.childNode(withName: "htJnaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJnaShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSugarTongsMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSugarTongsMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
