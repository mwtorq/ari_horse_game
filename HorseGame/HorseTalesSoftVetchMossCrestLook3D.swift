import SceneKit
import UIKit

/// Soft HT SoftVetchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZkxBlooms(on: root)
        addZkxStems(on: root)
        addZkxLeaves(on: root)
        addZkxBees(on: root)
        addZkxDew(on: root)
        addZkxGrass(on: root)
        addZkxButterfly(on: root)
        addZkxStone(on: root)
        addZkxSoil(on: root)
        addZkxCloth(on: root)
        addZkxBase(on: root)
        addZkxShadow(on: root)
        polishSoftVetchMossCrestMaterials(on: root)
    }

    private static func addZkxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZkxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkxBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZkxStems(on root: SCNNode) {
        if root.childNode(withName: "htZkxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkxStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZkxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZkxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkxLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZkxBees(on root: SCNNode) {
        if root.childNode(withName: "htZkxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkxBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZkxDew(on root: SCNNode) {
        if root.childNode(withName: "htZkxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkxDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZkxGrass(on root: SCNNode) {
        if root.childNode(withName: "htZkxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkxGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZkxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZkxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkxButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZkxStone(on root: SCNNode) {
        if root.childNode(withName: "htZkxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkxStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZkxSoil(on root: SCNNode) {
        if root.childNode(withName: "htZkxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkxSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVetchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZkxCloth(on root: SCNNode) {
        if root.childNode(withName: "htZkxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkxCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVetchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZkxBase(on root: SCNNode) {
        if root.childNode(withName: "htZkxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkxBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVetchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZkxShadow(on root: SCNNode) {
        if root.childNode(withName: "htZkxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZkxShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVetchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
