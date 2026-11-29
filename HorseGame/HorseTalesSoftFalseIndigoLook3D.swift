import SceneKit
import UIKit

/// Soft HT SoftFalseIndigo accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFalseIndigoLook3D {

    static func applyAll(on root: SCNNode) {
        addFliBlooms(on: root)
        addFliStems(on: root)
        addFliLeaves(on: root)
        addFliBees(on: root)
        addFliDew(on: root)
        addFliGrass(on: root)
        addFliButterfly(on: root)
        addFliStone(on: root)
        addFliSoil(on: root)
        addFliCloth(on: root)
        addFliBase(on: root)
        addFliShadow(on: root)
        polishSoftFalseIndigoMaterials(on: root)
    }

    private static func addFliBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFliBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFliBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFalseIndigoBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFliStems(on root: SCNNode) {
        if root.childNode(withName: "htFliStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFliStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFalseIndigoStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFliLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFliLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFliLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFalseIndigoLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFliBees(on root: SCNNode) {
        if root.childNode(withName: "htFliBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFliBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFalseIndigoBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFliDew(on root: SCNNode) {
        if root.childNode(withName: "htFliDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFliDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFalseIndigoDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFliGrass(on root: SCNNode) {
        if root.childNode(withName: "htFliGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFliGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFalseIndigoGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFliButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFliButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFliButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFalseIndigoButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFliStone(on root: SCNNode) {
        if root.childNode(withName: "htFliStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFliStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFalseIndigoStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFliSoil(on root: SCNNode) {
        if root.childNode(withName: "htFliSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFliSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFalseIndigoSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFliCloth(on root: SCNNode) {
        if root.childNode(withName: "htFliCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFliCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFalseIndigoCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFliBase(on root: SCNNode) {
        if root.childNode(withName: "htFliBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFliBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFalseIndigoBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFliShadow(on root: SCNNode) {
        if root.childNode(withName: "htFliShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFliShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFalseIndigoShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFalseIndigoMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
