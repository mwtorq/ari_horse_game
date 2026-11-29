import SceneKit
import UIKit

/// Soft HT SoftFlagPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIXHBlooms(on: root)
        addIXHStems(on: root)
        addIXHLeaves(on: root)
        addIXHBees(on: root)
        addIXHDew(on: root)
        addIXHGrass(on: root)
        addIXHButterfly(on: root)
        addIXHStone(on: root)
        addIXHSoil(on: root)
        addIXHCloth(on: root)
        addIXHBase(on: root)
        addIXHShadow(on: root)
        polishSoftFlagPinBarnMossCrestMaterials(on: root)
    }

    private static func addIXHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIXHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXHStems(on root: SCNNode) {
        if root.childNode(withName: "htIXHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIXHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIXHBees(on root: SCNNode) {
        if root.childNode(withName: "htIXHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXHDew(on root: SCNNode) {
        if root.childNode(withName: "htIXHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIXHGrass(on root: SCNNode) {
        if root.childNode(withName: "htIXHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIXHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIXHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXHStone(on root: SCNNode) {
        if root.childNode(withName: "htIXHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXHSoil(on root: SCNNode) {
        if root.childNode(withName: "htIXHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFlagPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXHCloth(on root: SCNNode) {
        if root.childNode(withName: "htIXHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFlagPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXHBase(on root: SCNNode) {
        if root.childNode(withName: "htIXHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFlagPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXHShadow(on root: SCNNode) {
        if root.childNode(withName: "htIXHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFlagPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
