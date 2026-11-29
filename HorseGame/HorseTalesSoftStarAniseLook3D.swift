import SceneKit
import UIKit

/// Soft HT SoftStarAnise accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarAniseLook3D {

    static func applyAll(on root: SCNNode) {
        addStnBlooms(on: root)
        addStnStems(on: root)
        addStnLeaves(on: root)
        addStnBees(on: root)
        addStnDew(on: root)
        addStnGrass(on: root)
        addStnButterfly(on: root)
        addStnStone(on: root)
        addStnSoil(on: root)
        addStnCloth(on: root)
        addStnBase(on: root)
        addStnShadow(on: root)
        polishSoftStarAniseMaterials(on: root)
    }

    private static func addStnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htStnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStnBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarAniseBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStnStems(on root: SCNNode) {
        if root.childNode(withName: "htStnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStnStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarAniseStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addStnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htStnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStnLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarAniseLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addStnBees(on root: SCNNode) {
        if root.childNode(withName: "htStnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStnBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarAniseBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStnDew(on root: SCNNode) {
        if root.childNode(withName: "htStnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStnDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarAniseDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addStnGrass(on root: SCNNode) {
        if root.childNode(withName: "htStnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStnGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarAniseGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addStnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htStnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStnButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarAniseButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStnStone(on root: SCNNode) {
        if root.childNode(withName: "htStnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStnStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarAniseStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addStnSoil(on root: SCNNode) {
        if root.childNode(withName: "htStnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStnSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStarAniseSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStnCloth(on root: SCNNode) {
        if root.childNode(withName: "htStnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStnCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStarAniseCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStnBase(on root: SCNNode) {
        if root.childNode(withName: "htStnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStnBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStarAniseBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStnShadow(on root: SCNNode) {
        if root.childNode(withName: "htStnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStnShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStarAniseShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarAniseMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
