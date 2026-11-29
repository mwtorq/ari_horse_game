import SceneKit
import UIKit

/// Soft HT SoftTubeClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubeClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJSEBlooms(on: root)
        addJSEStems(on: root)
        addJSELeaves(on: root)
        addJSEBees(on: root)
        addJSEDew(on: root)
        addJSEGrass(on: root)
        addJSEButterfly(on: root)
        addJSEStone(on: root)
        addJSESoil(on: root)
        addJSECloth(on: root)
        addJSEBase(on: root)
        addJSEShadow(on: root)
        polishSoftTubeClipBarnMossCrestMaterials(on: root)
    }

    private static func addJSEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJSEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubeClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSEStems(on root: SCNNode) {
        if root.childNode(withName: "htJSEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubeClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSELeaves(on root: SCNNode) {
        if root.childNode(withName: "htJSELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubeClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJSEBees(on root: SCNNode) {
        if root.childNode(withName: "htJSEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubeClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSEDew(on root: SCNNode) {
        if root.childNode(withName: "htJSEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubeClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJSEGrass(on root: SCNNode) {
        if root.childNode(withName: "htJSEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubeClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJSEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJSEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubeClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSEStone(on root: SCNNode) {
        if root.childNode(withName: "htJSEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubeClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSESoil(on root: SCNNode) {
        if root.childNode(withName: "htJSESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTubeClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSECloth(on root: SCNNode) {
        if root.childNode(withName: "htJSECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTubeClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSEBase(on root: SCNNode) {
        if root.childNode(withName: "htJSEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTubeClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSEShadow(on root: SCNNode) {
        if root.childNode(withName: "htJSEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTubeClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubeClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
