import SceneKit
import UIKit

/// Soft HT SoftFlagSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIWXBlooms(on: root)
        addIWXStems(on: root)
        addIWXLeaves(on: root)
        addIWXBees(on: root)
        addIWXDew(on: root)
        addIWXGrass(on: root)
        addIWXButterfly(on: root)
        addIWXStone(on: root)
        addIWXSoil(on: root)
        addIWXCloth(on: root)
        addIWXBase(on: root)
        addIWXShadow(on: root)
        polishSoftFlagSignBarnMossCrestMaterials(on: root)
    }

    private static func addIWXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIWXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWXStems(on root: SCNNode) {
        if root.childNode(withName: "htIWXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIWXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIWXBees(on root: SCNNode) {
        if root.childNode(withName: "htIWXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWXDew(on root: SCNNode) {
        if root.childNode(withName: "htIWXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIWXGrass(on root: SCNNode) {
        if root.childNode(withName: "htIWXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIWXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIWXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWXStone(on root: SCNNode) {
        if root.childNode(withName: "htIWXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWXSoil(on root: SCNNode) {
        if root.childNode(withName: "htIWXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFlagSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWXCloth(on root: SCNNode) {
        if root.childNode(withName: "htIWXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFlagSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWXBase(on root: SCNNode) {
        if root.childNode(withName: "htIWXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFlagSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWXShadow(on root: SCNNode) {
        if root.childNode(withName: "htIWXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFlagSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
