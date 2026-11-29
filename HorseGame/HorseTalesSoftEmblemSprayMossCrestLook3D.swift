import SceneKit
import UIKit

/// Soft HT SoftEmblemSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJTYBlooms(on: root)
        addJTYStems(on: root)
        addJTYLeaves(on: root)
        addJTYBees(on: root)
        addJTYDew(on: root)
        addJTYGrass(on: root)
        addJTYButterfly(on: root)
        addJTYStone(on: root)
        addJTYSoil(on: root)
        addJTYCloth(on: root)
        addJTYBase(on: root)
        addJTYShadow(on: root)
        polishSoftEmblemSprayMossCrestMaterials(on: root)
    }

    private static func addJTYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJTYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTYStems(on root: SCNNode) {
        if root.childNode(withName: "htJTYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJTYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJTYBees(on root: SCNNode) {
        if root.childNode(withName: "htJTYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTYDew(on root: SCNNode) {
        if root.childNode(withName: "htJTYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJTYGrass(on root: SCNNode) {
        if root.childNode(withName: "htJTYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJTYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJTYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTYStone(on root: SCNNode) {
        if root.childNode(withName: "htJTYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTYSoil(on root: SCNNode) {
        if root.childNode(withName: "htJTYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEmblemSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTYCloth(on root: SCNNode) {
        if root.childNode(withName: "htJTYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEmblemSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTYBase(on root: SCNNode) {
        if root.childNode(withName: "htJTYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEmblemSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTYShadow(on root: SCNNode) {
        if root.childNode(withName: "htJTYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEmblemSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
