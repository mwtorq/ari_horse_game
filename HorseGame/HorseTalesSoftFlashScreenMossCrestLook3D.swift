import SceneKit
import UIKit

/// Soft HT SoftFlashScreenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlashScreenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEHVBlooms(on: root)
        addEHVStems(on: root)
        addEHVLeaves(on: root)
        addEHVBees(on: root)
        addEHVDew(on: root)
        addEHVGrass(on: root)
        addEHVButterfly(on: root)
        addEHVStone(on: root)
        addEHVSoil(on: root)
        addEHVCloth(on: root)
        addEHVBase(on: root)
        addEHVShadow(on: root)
        polishSoftFlashScreenMossCrestMaterials(on: root)
    }

    private static func addEHVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEHVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlashScreenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHVStems(on root: SCNNode) {
        if root.childNode(withName: "htEHVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlashScreenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEHVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlashScreenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEHVBees(on root: SCNNode) {
        if root.childNode(withName: "htEHVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlashScreenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHVDew(on root: SCNNode) {
        if root.childNode(withName: "htEHVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlashScreenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEHVGrass(on root: SCNNode) {
        if root.childNode(withName: "htEHVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlashScreenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEHVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEHVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlashScreenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHVStone(on root: SCNNode) {
        if root.childNode(withName: "htEHVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlashScreenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHVSoil(on root: SCNNode) {
        if root.childNode(withName: "htEHVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFlashScreenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHVCloth(on root: SCNNode) {
        if root.childNode(withName: "htEHVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFlashScreenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHVBase(on root: SCNNode) {
        if root.childNode(withName: "htEHVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFlashScreenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHVShadow(on root: SCNNode) {
        if root.childNode(withName: "htEHVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFlashScreenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlashScreenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
