import SceneKit
import UIKit

/// Soft HT SoftSpoolHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKBEBlooms(on: root)
        addKBEStems(on: root)
        addKBELeaves(on: root)
        addKBEBees(on: root)
        addKBEDew(on: root)
        addKBEGrass(on: root)
        addKBEButterfly(on: root)
        addKBEStone(on: root)
        addKBESoil(on: root)
        addKBECloth(on: root)
        addKBEBase(on: root)
        addKBEShadow(on: root)
        polishSoftSpoolHookBarnMossCrestMaterials(on: root)
    }

    private static func addKBEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKBEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBEStems(on root: SCNNode) {
        if root.childNode(withName: "htKBEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBELeaves(on root: SCNNode) {
        if root.childNode(withName: "htKBELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKBEBees(on root: SCNNode) {
        if root.childNode(withName: "htKBEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBEDew(on root: SCNNode) {
        if root.childNode(withName: "htKBEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKBEGrass(on root: SCNNode) {
        if root.childNode(withName: "htKBEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKBEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKBEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBEStone(on root: SCNNode) {
        if root.childNode(withName: "htKBEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBESoil(on root: SCNNode) {
        if root.childNode(withName: "htKBESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpoolHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBECloth(on root: SCNNode) {
        if root.childNode(withName: "htKBECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpoolHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBEBase(on root: SCNNode) {
        if root.childNode(withName: "htKBEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpoolHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBEShadow(on root: SCNNode) {
        if root.childNode(withName: "htKBEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpoolHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
