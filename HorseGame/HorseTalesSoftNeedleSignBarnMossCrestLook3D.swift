import SceneKit
import UIKit

/// Soft HT SoftNeedleSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKCVBlooms(on: root)
        addKCVStems(on: root)
        addKCVLeaves(on: root)
        addKCVBees(on: root)
        addKCVDew(on: root)
        addKCVGrass(on: root)
        addKCVButterfly(on: root)
        addKCVStone(on: root)
        addKCVSoil(on: root)
        addKCVCloth(on: root)
        addKCVBase(on: root)
        addKCVShadow(on: root)
        polishSoftNeedleSignBarnMossCrestMaterials(on: root)
    }

    private static func addKCVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKCVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCVStems(on root: SCNNode) {
        if root.childNode(withName: "htKCVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKCVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKCVBees(on root: SCNNode) {
        if root.childNode(withName: "htKCVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCVDew(on root: SCNNode) {
        if root.childNode(withName: "htKCVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKCVGrass(on root: SCNNode) {
        if root.childNode(withName: "htKCVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKCVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKCVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCVStone(on root: SCNNode) {
        if root.childNode(withName: "htKCVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCVSoil(on root: SCNNode) {
        if root.childNode(withName: "htKCVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNeedleSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCVCloth(on root: SCNNode) {
        if root.childNode(withName: "htKCVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNeedleSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCVBase(on root: SCNNode) {
        if root.childNode(withName: "htKCVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNeedleSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCVShadow(on root: SCNNode) {
        if root.childNode(withName: "htKCVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNeedleSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
