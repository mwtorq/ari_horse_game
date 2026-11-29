import SceneKit
import UIKit

/// Soft HT SoftLaurelSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJDYBlooms(on: root)
        addJDYStems(on: root)
        addJDYLeaves(on: root)
        addJDYBees(on: root)
        addJDYDew(on: root)
        addJDYGrass(on: root)
        addJDYButterfly(on: root)
        addJDYStone(on: root)
        addJDYSoil(on: root)
        addJDYCloth(on: root)
        addJDYBase(on: root)
        addJDYShadow(on: root)
        polishSoftLaurelSprayMossCrestMaterials(on: root)
    }

    private static func addJDYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJDYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDYStems(on root: SCNNode) {
        if root.childNode(withName: "htJDYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJDYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJDYBees(on root: SCNNode) {
        if root.childNode(withName: "htJDYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDYDew(on root: SCNNode) {
        if root.childNode(withName: "htJDYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJDYGrass(on root: SCNNode) {
        if root.childNode(withName: "htJDYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJDYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJDYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDYStone(on root: SCNNode) {
        if root.childNode(withName: "htJDYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDYSoil(on root: SCNNode) {
        if root.childNode(withName: "htJDYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLaurelSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDYCloth(on root: SCNNode) {
        if root.childNode(withName: "htJDYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLaurelSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDYBase(on root: SCNNode) {
        if root.childNode(withName: "htJDYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLaurelSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDYShadow(on root: SCNNode) {
        if root.childNode(withName: "htJDYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLaurelSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
