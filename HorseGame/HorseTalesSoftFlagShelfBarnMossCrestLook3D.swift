import SceneKit
import UIKit

/// Soft HT SoftFlagShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIWVBlooms(on: root)
        addIWVStems(on: root)
        addIWVLeaves(on: root)
        addIWVBees(on: root)
        addIWVDew(on: root)
        addIWVGrass(on: root)
        addIWVButterfly(on: root)
        addIWVStone(on: root)
        addIWVSoil(on: root)
        addIWVCloth(on: root)
        addIWVBase(on: root)
        addIWVShadow(on: root)
        polishSoftFlagShelfBarnMossCrestMaterials(on: root)
    }

    private static func addIWVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIWVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWVStems(on root: SCNNode) {
        if root.childNode(withName: "htIWVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIWVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIWVBees(on root: SCNNode) {
        if root.childNode(withName: "htIWVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWVDew(on root: SCNNode) {
        if root.childNode(withName: "htIWVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIWVGrass(on root: SCNNode) {
        if root.childNode(withName: "htIWVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIWVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIWVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWVStone(on root: SCNNode) {
        if root.childNode(withName: "htIWVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWVSoil(on root: SCNNode) {
        if root.childNode(withName: "htIWVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFlagShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWVCloth(on root: SCNNode) {
        if root.childNode(withName: "htIWVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFlagShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWVBase(on root: SCNNode) {
        if root.childNode(withName: "htIWVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFlagShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWVShadow(on root: SCNNode) {
        if root.childNode(withName: "htIWVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFlagShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
