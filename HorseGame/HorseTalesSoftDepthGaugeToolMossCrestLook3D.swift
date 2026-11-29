import SceneKit
import UIKit

/// Soft HT SoftDepthGaugeToolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDepthGaugeToolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDKEBlooms(on: root)
        addDKEStems(on: root)
        addDKELeaves(on: root)
        addDKEBees(on: root)
        addDKEDew(on: root)
        addDKEGrass(on: root)
        addDKEButterfly(on: root)
        addDKEStone(on: root)
        addDKESoil(on: root)
        addDKECloth(on: root)
        addDKEBase(on: root)
        addDKEShadow(on: root)
        polishSoftDepthGaugeToolMossCrestMaterials(on: root)
    }

    private static func addDKEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDKEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKEBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDepthGaugeToolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKEStems(on root: SCNNode) {
        if root.childNode(withName: "htDKEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKEStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDepthGaugeToolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKELeaves(on root: SCNNode) {
        if root.childNode(withName: "htDKELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKELeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDepthGaugeToolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDKEBees(on root: SCNNode) {
        if root.childNode(withName: "htDKEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKEBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDepthGaugeToolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKEDew(on root: SCNNode) {
        if root.childNode(withName: "htDKEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKEDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDepthGaugeToolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDKEGrass(on root: SCNNode) {
        if root.childNode(withName: "htDKEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKEGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDepthGaugeToolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDKEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDKEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKEButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDepthGaugeToolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKEStone(on root: SCNNode) {
        if root.childNode(withName: "htDKEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKEStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDepthGaugeToolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKESoil(on root: SCNNode) {
        if root.childNode(withName: "htDKESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKESoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDepthGaugeToolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKECloth(on root: SCNNode) {
        if root.childNode(withName: "htDKECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKECloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDepthGaugeToolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKEBase(on root: SCNNode) {
        if root.childNode(withName: "htDKEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKEBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDepthGaugeToolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKEShadow(on root: SCNNode) {
        if root.childNode(withName: "htDKEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKEShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDepthGaugeToolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDepthGaugeToolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
