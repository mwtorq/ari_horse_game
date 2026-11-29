import SceneKit
import UIKit

/// Soft HT SoftJicama accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJicamaLook3D {

    static func applyAll(on root: SCNNode) {
        addJicBlooms(on: root)
        addJicStems(on: root)
        addJicLeaves(on: root)
        addJicBees(on: root)
        addJicDew(on: root)
        addJicGrass(on: root)
        addJicButterfly(on: root)
        addJicStone(on: root)
        addJicSoil(on: root)
        addJicCloth(on: root)
        addJicBase(on: root)
        addJicShadow(on: root)
        polishSoftJicamaMaterials(on: root)
    }

    private static func addJicBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJicBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJicBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softJicamaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJicStems(on root: SCNNode) {
        if root.childNode(withName: "htJicStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJicStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softJicamaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJicLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJicLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJicLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softJicamaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJicBees(on root: SCNNode) {
        if root.childNode(withName: "htJicBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJicBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softJicamaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJicDew(on root: SCNNode) {
        if root.childNode(withName: "htJicDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJicDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softJicamaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJicGrass(on root: SCNNode) {
        if root.childNode(withName: "htJicGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJicGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softJicamaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJicButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJicButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJicButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softJicamaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJicStone(on root: SCNNode) {
        if root.childNode(withName: "htJicStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJicStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softJicamaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJicSoil(on root: SCNNode) {
        if root.childNode(withName: "htJicSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJicSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJicamaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJicCloth(on root: SCNNode) {
        if root.childNode(withName: "htJicCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJicCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJicamaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJicBase(on root: SCNNode) {
        if root.childNode(withName: "htJicBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJicBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJicamaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJicShadow(on root: SCNNode) {
        if root.childNode(withName: "htJicShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJicShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJicamaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJicamaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
