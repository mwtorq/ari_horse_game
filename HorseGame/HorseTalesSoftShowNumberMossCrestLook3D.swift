import SceneKit
import UIKit

/// Soft HT SoftShowNumberMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShowNumberMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQbfBlooms(on: root)
        addQbfStems(on: root)
        addQbfLeaves(on: root)
        addQbfBees(on: root)
        addQbfDew(on: root)
        addQbfGrass(on: root)
        addQbfButterfly(on: root)
        addQbfStone(on: root)
        addQbfSoil(on: root)
        addQbfCloth(on: root)
        addQbfBase(on: root)
        addQbfShadow(on: root)
        polishSoftShowNumberMossCrestMaterials(on: root)
    }

    private static func addQbfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQbfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbfBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softShowNumberMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQbfStems(on root: SCNNode) {
        if root.childNode(withName: "htQbfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbfStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softShowNumberMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQbfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQbfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbfLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softShowNumberMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQbfBees(on root: SCNNode) {
        if root.childNode(withName: "htQbfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbfBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softShowNumberMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQbfDew(on root: SCNNode) {
        if root.childNode(withName: "htQbfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbfDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softShowNumberMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQbfGrass(on root: SCNNode) {
        if root.childNode(withName: "htQbfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbfGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softShowNumberMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQbfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQbfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbfButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softShowNumberMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQbfStone(on root: SCNNode) {
        if root.childNode(withName: "htQbfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbfStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softShowNumberMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQbfSoil(on root: SCNNode) {
        if root.childNode(withName: "htQbfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbfSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShowNumberMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQbfCloth(on root: SCNNode) {
        if root.childNode(withName: "htQbfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbfCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShowNumberMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQbfBase(on root: SCNNode) {
        if root.childNode(withName: "htQbfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbfBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShowNumberMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQbfShadow(on root: SCNNode) {
        if root.childNode(withName: "htQbfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbfShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShowNumberMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShowNumberMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
