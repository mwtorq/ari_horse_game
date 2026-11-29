import SceneKit
import UIKit

/// Soft HT SoftGobletStrawBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGobletStrawBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGCEBlooms(on: root)
        addGCEStems(on: root)
        addGCELeaves(on: root)
        addGCEBees(on: root)
        addGCEDew(on: root)
        addGCEGrass(on: root)
        addGCEButterfly(on: root)
        addGCEStone(on: root)
        addGCESoil(on: root)
        addGCECloth(on: root)
        addGCEBase(on: root)
        addGCEShadow(on: root)
        polishSoftGobletStrawBarnMossCrestMaterials(on: root)
    }

    private static func addGCEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGCEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGobletStrawBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCEStems(on root: SCNNode) {
        if root.childNode(withName: "htGCEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGobletStrawBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCELeaves(on root: SCNNode) {
        if root.childNode(withName: "htGCELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGobletStrawBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGCEBees(on root: SCNNode) {
        if root.childNode(withName: "htGCEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGobletStrawBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCEDew(on root: SCNNode) {
        if root.childNode(withName: "htGCEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGobletStrawBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGCEGrass(on root: SCNNode) {
        if root.childNode(withName: "htGCEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGobletStrawBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGCEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGCEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGobletStrawBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCEStone(on root: SCNNode) {
        if root.childNode(withName: "htGCEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGobletStrawBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCESoil(on root: SCNNode) {
        if root.childNode(withName: "htGCESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGobletStrawBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCECloth(on root: SCNNode) {
        if root.childNode(withName: "htGCECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGobletStrawBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCEBase(on root: SCNNode) {
        if root.childNode(withName: "htGCEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGobletStrawBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCEShadow(on root: SCNNode) {
        if root.childNode(withName: "htGCEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGobletStrawBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGobletStrawBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
