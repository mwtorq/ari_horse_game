import SceneKit
import UIKit

/// Soft HT SoftJerusalem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJerusalemLook3D {

    static func applyAll(on root: SCNNode) {
        addJrsBlooms(on: root)
        addJrsStems(on: root)
        addJrsLeaves(on: root)
        addJrsBees(on: root)
        addJrsDew(on: root)
        addJrsGrass(on: root)
        addJrsButterfly(on: root)
        addJrsStone(on: root)
        addJrsSoil(on: root)
        addJrsCloth(on: root)
        addJrsBase(on: root)
        addJrsShadow(on: root)
        polishSoftJerusalemMaterials(on: root)
    }

    private static func addJrsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJrsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJrsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softJerusalemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJrsStems(on root: SCNNode) {
        if root.childNode(withName: "htJrsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJrsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softJerusalemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJrsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJrsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJrsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softJerusalemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJrsBees(on root: SCNNode) {
        if root.childNode(withName: "htJrsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJrsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softJerusalemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJrsDew(on root: SCNNode) {
        if root.childNode(withName: "htJrsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJrsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softJerusalemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJrsGrass(on root: SCNNode) {
        if root.childNode(withName: "htJrsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJrsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softJerusalemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJrsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJrsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJrsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softJerusalemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJrsStone(on root: SCNNode) {
        if root.childNode(withName: "htJrsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJrsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softJerusalemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJrsSoil(on root: SCNNode) {
        if root.childNode(withName: "htJrsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJrsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJerusalemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJrsCloth(on root: SCNNode) {
        if root.childNode(withName: "htJrsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJrsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJerusalemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJrsBase(on root: SCNNode) {
        if root.childNode(withName: "htJrsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJrsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJerusalemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJrsShadow(on root: SCNNode) {
        if root.childNode(withName: "htJrsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJrsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJerusalemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJerusalemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
