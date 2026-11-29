import SceneKit
import UIKit

/// Soft HT SoftFencePlankBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFencePlankBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGVVBlooms(on: root)
        addGVVStems(on: root)
        addGVVLeaves(on: root)
        addGVVBees(on: root)
        addGVVDew(on: root)
        addGVVGrass(on: root)
        addGVVButterfly(on: root)
        addGVVStone(on: root)
        addGVVSoil(on: root)
        addGVVCloth(on: root)
        addGVVBase(on: root)
        addGVVShadow(on: root)
        polishSoftFencePlankBarnMossCrestMaterials(on: root)
    }

    private static func addGVVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGVVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFencePlankBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVVStems(on root: SCNNode) {
        if root.childNode(withName: "htGVVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFencePlankBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGVVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFencePlankBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGVVBees(on root: SCNNode) {
        if root.childNode(withName: "htGVVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFencePlankBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVVDew(on root: SCNNode) {
        if root.childNode(withName: "htGVVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFencePlankBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGVVGrass(on root: SCNNode) {
        if root.childNode(withName: "htGVVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFencePlankBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGVVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGVVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFencePlankBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVVStone(on root: SCNNode) {
        if root.childNode(withName: "htGVVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFencePlankBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVVSoil(on root: SCNNode) {
        if root.childNode(withName: "htGVVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFencePlankBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVVCloth(on root: SCNNode) {
        if root.childNode(withName: "htGVVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFencePlankBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVVBase(on root: SCNNode) {
        if root.childNode(withName: "htGVVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFencePlankBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVVShadow(on root: SCNNode) {
        if root.childNode(withName: "htGVVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFencePlankBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFencePlankBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
