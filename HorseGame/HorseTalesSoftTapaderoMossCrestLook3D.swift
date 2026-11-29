import SceneKit
import UIKit

/// Soft HT SoftTapaderoMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTapaderoMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAYEBlooms(on: root)
        addAYEStems(on: root)
        addAYELeaves(on: root)
        addAYEBees(on: root)
        addAYEDew(on: root)
        addAYEGrass(on: root)
        addAYEButterfly(on: root)
        addAYEStone(on: root)
        addAYESoil(on: root)
        addAYECloth(on: root)
        addAYEBase(on: root)
        addAYEShadow(on: root)
        polishSoftTapaderoMossCrestMaterials(on: root)
    }

    private static func addAYEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAYEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYEBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTapaderoMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYEStems(on root: SCNNode) {
        if root.childNode(withName: "htAYEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYEStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTapaderoMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYELeaves(on root: SCNNode) {
        if root.childNode(withName: "htAYELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYELeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTapaderoMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAYEBees(on root: SCNNode) {
        if root.childNode(withName: "htAYEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYEBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTapaderoMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYEDew(on root: SCNNode) {
        if root.childNode(withName: "htAYEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYEDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTapaderoMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAYEGrass(on root: SCNNode) {
        if root.childNode(withName: "htAYEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYEGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTapaderoMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAYEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAYEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYEButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTapaderoMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYEStone(on root: SCNNode) {
        if root.childNode(withName: "htAYEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYEStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTapaderoMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYESoil(on root: SCNNode) {
        if root.childNode(withName: "htAYESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYESoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTapaderoMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYECloth(on root: SCNNode) {
        if root.childNode(withName: "htAYECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYECloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTapaderoMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYEBase(on root: SCNNode) {
        if root.childNode(withName: "htAYEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYEBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTapaderoMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYEShadow(on root: SCNNode) {
        if root.childNode(withName: "htAYEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYEShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTapaderoMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTapaderoMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
