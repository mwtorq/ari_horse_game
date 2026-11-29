import SceneKit
import UIKit

/// Soft HT SoftRiserPadBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRiserPadBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFKEBlooms(on: root)
        addFKEStems(on: root)
        addFKELeaves(on: root)
        addFKEBees(on: root)
        addFKEDew(on: root)
        addFKEGrass(on: root)
        addFKEButterfly(on: root)
        addFKEStone(on: root)
        addFKESoil(on: root)
        addFKECloth(on: root)
        addFKEBase(on: root)
        addFKEShadow(on: root)
        polishSoftRiserPadBarnMossCrestMaterials(on: root)
    }

    private static func addFKEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFKEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRiserPadBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKEStems(on root: SCNNode) {
        if root.childNode(withName: "htFKEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRiserPadBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKELeaves(on root: SCNNode) {
        if root.childNode(withName: "htFKELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRiserPadBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFKEBees(on root: SCNNode) {
        if root.childNode(withName: "htFKEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRiserPadBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKEDew(on root: SCNNode) {
        if root.childNode(withName: "htFKEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRiserPadBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFKEGrass(on root: SCNNode) {
        if root.childNode(withName: "htFKEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRiserPadBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFKEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFKEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRiserPadBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKEStone(on root: SCNNode) {
        if root.childNode(withName: "htFKEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRiserPadBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKESoil(on root: SCNNode) {
        if root.childNode(withName: "htFKESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRiserPadBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKECloth(on root: SCNNode) {
        if root.childNode(withName: "htFKECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRiserPadBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKEBase(on root: SCNNode) {
        if root.childNode(withName: "htFKEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRiserPadBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKEShadow(on root: SCNNode) {
        if root.childNode(withName: "htFKEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRiserPadBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRiserPadBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
