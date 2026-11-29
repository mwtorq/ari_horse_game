import SceneKit
import UIKit

/// Soft HT SoftIVCatheterBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIVCatheterBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGDVBlooms(on: root)
        addGDVStems(on: root)
        addGDVLeaves(on: root)
        addGDVBees(on: root)
        addGDVDew(on: root)
        addGDVGrass(on: root)
        addGDVButterfly(on: root)
        addGDVStone(on: root)
        addGDVSoil(on: root)
        addGDVCloth(on: root)
        addGDVBase(on: root)
        addGDVShadow(on: root)
        polishSoftIVCatheterBarnMossCrestMaterials(on: root)
    }

    private static func addGDVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGDVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softIVCatheterBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDVStems(on root: SCNNode) {
        if root.childNode(withName: "htGDVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softIVCatheterBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGDVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softIVCatheterBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGDVBees(on root: SCNNode) {
        if root.childNode(withName: "htGDVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softIVCatheterBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDVDew(on root: SCNNode) {
        if root.childNode(withName: "htGDVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softIVCatheterBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGDVGrass(on root: SCNNode) {
        if root.childNode(withName: "htGDVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softIVCatheterBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGDVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGDVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softIVCatheterBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDVStone(on root: SCNNode) {
        if root.childNode(withName: "htGDVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softIVCatheterBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDVSoil(on root: SCNNode) {
        if root.childNode(withName: "htGDVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softIVCatheterBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDVCloth(on root: SCNNode) {
        if root.childNode(withName: "htGDVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softIVCatheterBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDVBase(on root: SCNNode) {
        if root.childNode(withName: "htGDVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softIVCatheterBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDVShadow(on root: SCNNode) {
        if root.childNode(withName: "htGDVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softIVCatheterBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIVCatheterBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
