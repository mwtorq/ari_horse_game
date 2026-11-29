import SceneKit
import UIKit

/// Soft HT SoftLidLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKAVBlooms(on: root)
        addKAVStems(on: root)
        addKAVLeaves(on: root)
        addKAVBees(on: root)
        addKAVDew(on: root)
        addKAVGrass(on: root)
        addKAVButterfly(on: root)
        addKAVStone(on: root)
        addKAVSoil(on: root)
        addKAVCloth(on: root)
        addKAVBase(on: root)
        addKAVShadow(on: root)
        polishSoftLidLoopBarnMossCrestMaterials(on: root)
    }

    private static func addKAVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKAVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAVStems(on root: SCNNode) {
        if root.childNode(withName: "htKAVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKAVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKAVBees(on root: SCNNode) {
        if root.childNode(withName: "htKAVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAVDew(on root: SCNNode) {
        if root.childNode(withName: "htKAVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKAVGrass(on root: SCNNode) {
        if root.childNode(withName: "htKAVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKAVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKAVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAVStone(on root: SCNNode) {
        if root.childNode(withName: "htKAVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAVSoil(on root: SCNNode) {
        if root.childNode(withName: "htKAVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLidLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAVCloth(on root: SCNNode) {
        if root.childNode(withName: "htKAVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLidLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAVBase(on root: SCNNode) {
        if root.childNode(withName: "htKAVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLidLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAVShadow(on root: SCNNode) {
        if root.childNode(withName: "htKAVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLidLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
