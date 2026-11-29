import SceneKit
import UIKit

/// Soft HT SoftGarlic accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGarlicLook3D {

    static func applyAll(on root: SCNNode) {
        addSgaBlooms(on: root)
        addSgaStems(on: root)
        addSgaLeaves(on: root)
        addSgaBees(on: root)
        addSgaDew(on: root)
        addSgaGrass(on: root)
        addSgaButterfly(on: root)
        addSgaStone(on: root)
        addSgaSoil(on: root)
        addSgaCloth(on: root)
        addSgaBase(on: root)
        addSgaShadow(on: root)
        polishSoftGarlicMaterials(on: root)
    }

    private static func addSgaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSgaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgaBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGarlicBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSgaStems(on root: SCNNode) {
        if root.childNode(withName: "htSgaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgaStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGarlicStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSgaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSgaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgaLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGarlicLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSgaBees(on root: SCNNode) {
        if root.childNode(withName: "htSgaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgaBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGarlicBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSgaDew(on root: SCNNode) {
        if root.childNode(withName: "htSgaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgaDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGarlicDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSgaGrass(on root: SCNNode) {
        if root.childNode(withName: "htSgaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgaGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGarlicGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSgaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSgaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgaButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGarlicButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSgaStone(on root: SCNNode) {
        if root.childNode(withName: "htSgaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgaStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGarlicStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSgaSoil(on root: SCNNode) {
        if root.childNode(withName: "htSgaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgaSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGarlicSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSgaCloth(on root: SCNNode) {
        if root.childNode(withName: "htSgaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgaCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGarlicCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSgaBase(on root: SCNNode) {
        if root.childNode(withName: "htSgaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgaBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGarlicBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSgaShadow(on root: SCNNode) {
        if root.childNode(withName: "htSgaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgaShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGarlicShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGarlicMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
