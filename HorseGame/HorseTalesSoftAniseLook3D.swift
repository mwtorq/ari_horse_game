import SceneKit
import UIKit

/// Soft HT SoftAnise accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAniseLook3D {

    static func applyAll(on root: SCNNode) {
        addAniBlooms(on: root)
        addAniStems(on: root)
        addAniLeaves(on: root)
        addAniBees(on: root)
        addAniDew(on: root)
        addAniGrass(on: root)
        addAniButterfly(on: root)
        addAniStone(on: root)
        addAniSoil(on: root)
        addAniCloth(on: root)
        addAniBase(on: root)
        addAniShadow(on: root)
        polishSoftAniseMaterials(on: root)
    }

    private static func addAniBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAniBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAniBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAniseBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAniStems(on root: SCNNode) {
        if root.childNode(withName: "htAniStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAniStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAniseStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAniLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAniLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAniLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAniseLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAniBees(on root: SCNNode) {
        if root.childNode(withName: "htAniBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAniBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAniseBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAniDew(on root: SCNNode) {
        if root.childNode(withName: "htAniDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAniDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAniseDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAniGrass(on root: SCNNode) {
        if root.childNode(withName: "htAniGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAniGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAniseGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAniButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAniButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAniButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAniseButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAniStone(on root: SCNNode) {
        if root.childNode(withName: "htAniStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAniStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAniseStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAniSoil(on root: SCNNode) {
        if root.childNode(withName: "htAniSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAniSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAniCloth(on root: SCNNode) {
        if root.childNode(withName: "htAniCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAniCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAniBase(on root: SCNNode) {
        if root.childNode(withName: "htAniBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAniBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAniShadow(on root: SCNNode) {
        if root.childNode(withName: "htAniShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAniShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAniseMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
