import SceneKit
import UIKit

/// Soft HT SoftStableBandageMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableBandageMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSydBlooms(on: root)
        addSydStems(on: root)
        addSydLeaves(on: root)
        addSydBees(on: root)
        addSydDew(on: root)
        addSydGrass(on: root)
        addSydButterfly(on: root)
        addSydStone(on: root)
        addSydSoil(on: root)
        addSydCloth(on: root)
        addSydBase(on: root)
        addSydShadow(on: root)
        polishSoftStableBandageMossCrestMaterials(on: root)
    }

    private static func addSydBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSydBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSydBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableBandageMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSydStems(on root: SCNNode) {
        if root.childNode(withName: "htSydStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSydStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableBandageMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSydLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSydLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSydLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableBandageMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSydBees(on root: SCNNode) {
        if root.childNode(withName: "htSydBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSydBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableBandageMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSydDew(on root: SCNNode) {
        if root.childNode(withName: "htSydDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSydDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableBandageMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSydGrass(on root: SCNNode) {
        if root.childNode(withName: "htSydGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSydGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableBandageMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSydButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSydButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSydButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableBandageMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSydStone(on root: SCNNode) {
        if root.childNode(withName: "htSydStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSydStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableBandageMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSydSoil(on root: SCNNode) {
        if root.childNode(withName: "htSydSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSydSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableBandageMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSydCloth(on root: SCNNode) {
        if root.childNode(withName: "htSydCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSydCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableBandageMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSydBase(on root: SCNNode) {
        if root.childNode(withName: "htSydBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSydBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableBandageMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSydShadow(on root: SCNNode) {
        if root.childNode(withName: "htSydShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSydShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableBandageMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableBandageMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
