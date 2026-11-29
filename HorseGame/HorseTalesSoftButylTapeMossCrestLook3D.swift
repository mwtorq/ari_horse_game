import SceneKit
import UIKit

/// Soft HT SoftButylTapeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftButylTapeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addESEBlooms(on: root)
        addESEStems(on: root)
        addESELeaves(on: root)
        addESEBees(on: root)
        addESEDew(on: root)
        addESEGrass(on: root)
        addESEButterfly(on: root)
        addESEStone(on: root)
        addESESoil(on: root)
        addESECloth(on: root)
        addESEBase(on: root)
        addESEShadow(on: root)
        polishSoftButylTapeMossCrestMaterials(on: root)
    }

    private static func addESEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htESEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softButylTapeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESEStems(on root: SCNNode) {
        if root.childNode(withName: "htESEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softButylTapeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESELeaves(on root: SCNNode) {
        if root.childNode(withName: "htESELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softButylTapeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addESEBees(on root: SCNNode) {
        if root.childNode(withName: "htESEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softButylTapeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESEDew(on root: SCNNode) {
        if root.childNode(withName: "htESEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softButylTapeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addESEGrass(on root: SCNNode) {
        if root.childNode(withName: "htESEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softButylTapeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addESEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htESEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softButylTapeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESEStone(on root: SCNNode) {
        if root.childNode(withName: "htESEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softButylTapeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESESoil(on root: SCNNode) {
        if root.childNode(withName: "htESESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softButylTapeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESECloth(on root: SCNNode) {
        if root.childNode(withName: "htESECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softButylTapeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESEBase(on root: SCNNode) {
        if root.childNode(withName: "htESEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softButylTapeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESEShadow(on root: SCNNode) {
        if root.childNode(withName: "htESEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softButylTapeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftButylTapeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
