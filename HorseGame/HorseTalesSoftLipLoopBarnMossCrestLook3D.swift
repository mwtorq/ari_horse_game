import SceneKit
import UIKit

/// Soft HT SoftLipLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKLXBlooms(on: root)
        addKLXStems(on: root)
        addKLXLeaves(on: root)
        addKLXBees(on: root)
        addKLXDew(on: root)
        addKLXGrass(on: root)
        addKLXButterfly(on: root)
        addKLXStone(on: root)
        addKLXSoil(on: root)
        addKLXCloth(on: root)
        addKLXBase(on: root)
        addKLXShadow(on: root)
        polishSoftLipLoopBarnMossCrestMaterials(on: root)
    }

    private static func addKLXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKLXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLXStems(on root: SCNNode) {
        if root.childNode(withName: "htKLXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKLXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKLXBees(on root: SCNNode) {
        if root.childNode(withName: "htKLXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLXDew(on root: SCNNode) {
        if root.childNode(withName: "htKLXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKLXGrass(on root: SCNNode) {
        if root.childNode(withName: "htKLXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKLXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKLXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLXStone(on root: SCNNode) {
        if root.childNode(withName: "htKLXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLXSoil(on root: SCNNode) {
        if root.childNode(withName: "htKLXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLipLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLXCloth(on root: SCNNode) {
        if root.childNode(withName: "htKLXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLipLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLXBase(on root: SCNNode) {
        if root.childNode(withName: "htKLXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLipLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLXShadow(on root: SCNNode) {
        if root.childNode(withName: "htKLXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLipLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
