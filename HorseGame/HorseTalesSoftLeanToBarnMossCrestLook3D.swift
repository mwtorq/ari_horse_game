import SceneKit
import UIKit

/// Soft HT SoftLeanToBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeanToBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFYEBlooms(on: root)
        addFYEStems(on: root)
        addFYELeaves(on: root)
        addFYEBees(on: root)
        addFYEDew(on: root)
        addFYEGrass(on: root)
        addFYEButterfly(on: root)
        addFYEStone(on: root)
        addFYESoil(on: root)
        addFYECloth(on: root)
        addFYEBase(on: root)
        addFYEShadow(on: root)
        polishSoftLeanToBarnMossCrestMaterials(on: root)
    }

    private static func addFYEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFYEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeanToBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYEStems(on root: SCNNode) {
        if root.childNode(withName: "htFYEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeanToBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYELeaves(on root: SCNNode) {
        if root.childNode(withName: "htFYELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeanToBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFYEBees(on root: SCNNode) {
        if root.childNode(withName: "htFYEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeanToBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYEDew(on root: SCNNode) {
        if root.childNode(withName: "htFYEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeanToBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFYEGrass(on root: SCNNode) {
        if root.childNode(withName: "htFYEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeanToBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFYEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFYEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeanToBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYEStone(on root: SCNNode) {
        if root.childNode(withName: "htFYEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeanToBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYESoil(on root: SCNNode) {
        if root.childNode(withName: "htFYESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLeanToBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYECloth(on root: SCNNode) {
        if root.childNode(withName: "htFYECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLeanToBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYEBase(on root: SCNNode) {
        if root.childNode(withName: "htFYEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLeanToBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYEShadow(on root: SCNNode) {
        if root.childNode(withName: "htFYEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLeanToBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeanToBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
