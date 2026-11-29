import SceneKit
import UIKit

/// Soft HT SoftJalapenoCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJalapenoCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJanBlooms(on: root)
        addJanStems(on: root)
        addJanLeaves(on: root)
        addJanBees(on: root)
        addJanDew(on: root)
        addJanGrass(on: root)
        addJanButterfly(on: root)
        addJanStone(on: root)
        addJanSoil(on: root)
        addJanCloth(on: root)
        addJanBase(on: root)
        addJanShadow(on: root)
        polishSoftJalapenoCrestMaterials(on: root)
    }

    private static func addJanBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJanBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJanBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softJalapenoCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJanStems(on root: SCNNode) {
        if root.childNode(withName: "htJanStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJanStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softJalapenoCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJanLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJanLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJanLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softJalapenoCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJanBees(on root: SCNNode) {
        if root.childNode(withName: "htJanBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJanBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softJalapenoCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJanDew(on root: SCNNode) {
        if root.childNode(withName: "htJanDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJanDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softJalapenoCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJanGrass(on root: SCNNode) {
        if root.childNode(withName: "htJanGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJanGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softJalapenoCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJanButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJanButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJanButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softJalapenoCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJanStone(on root: SCNNode) {
        if root.childNode(withName: "htJanStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJanStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softJalapenoCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJanSoil(on root: SCNNode) {
        if root.childNode(withName: "htJanSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJanSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJalapenoCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJanCloth(on root: SCNNode) {
        if root.childNode(withName: "htJanCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJanCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJalapenoCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJanBase(on root: SCNNode) {
        if root.childNode(withName: "htJanBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJanBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJalapenoCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJanShadow(on root: SCNNode) {
        if root.childNode(withName: "htJanShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJanShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJalapenoCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJalapenoCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
