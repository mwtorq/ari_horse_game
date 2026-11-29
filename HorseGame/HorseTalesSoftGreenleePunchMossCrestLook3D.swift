import SceneKit
import UIKit

/// Soft HT SoftGreenleePunchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGreenleePunchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEWEBlooms(on: root)
        addEWEStems(on: root)
        addEWELeaves(on: root)
        addEWEBees(on: root)
        addEWEDew(on: root)
        addEWEGrass(on: root)
        addEWEButterfly(on: root)
        addEWEStone(on: root)
        addEWESoil(on: root)
        addEWECloth(on: root)
        addEWEBase(on: root)
        addEWEShadow(on: root)
        polishSoftGreenleePunchMossCrestMaterials(on: root)
    }

    private static func addEWEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEWEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGreenleePunchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWEStems(on root: SCNNode) {
        if root.childNode(withName: "htEWEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGreenleePunchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWELeaves(on root: SCNNode) {
        if root.childNode(withName: "htEWELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGreenleePunchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEWEBees(on root: SCNNode) {
        if root.childNode(withName: "htEWEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGreenleePunchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWEDew(on root: SCNNode) {
        if root.childNode(withName: "htEWEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGreenleePunchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEWEGrass(on root: SCNNode) {
        if root.childNode(withName: "htEWEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGreenleePunchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEWEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEWEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGreenleePunchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWEStone(on root: SCNNode) {
        if root.childNode(withName: "htEWEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGreenleePunchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWESoil(on root: SCNNode) {
        if root.childNode(withName: "htEWESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGreenleePunchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWECloth(on root: SCNNode) {
        if root.childNode(withName: "htEWECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGreenleePunchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWEBase(on root: SCNNode) {
        if root.childNode(withName: "htEWEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGreenleePunchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWEShadow(on root: SCNNode) {
        if root.childNode(withName: "htEWEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGreenleePunchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGreenleePunchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
