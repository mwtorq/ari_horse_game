import SceneKit
import UIKit

/// Soft HT SoftTrophyLidBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophyLidBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIPVBlooms(on: root)
        addIPVStems(on: root)
        addIPVLeaves(on: root)
        addIPVBees(on: root)
        addIPVDew(on: root)
        addIPVGrass(on: root)
        addIPVButterfly(on: root)
        addIPVStone(on: root)
        addIPVSoil(on: root)
        addIPVCloth(on: root)
        addIPVBase(on: root)
        addIPVShadow(on: root)
        polishSoftTrophyLidBarnMossCrestMaterials(on: root)
    }

    private static func addIPVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIPVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophyLidBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPVStems(on root: SCNNode) {
        if root.childNode(withName: "htIPVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophyLidBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIPVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophyLidBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIPVBees(on root: SCNNode) {
        if root.childNode(withName: "htIPVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophyLidBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPVDew(on root: SCNNode) {
        if root.childNode(withName: "htIPVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophyLidBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIPVGrass(on root: SCNNode) {
        if root.childNode(withName: "htIPVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophyLidBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIPVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIPVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophyLidBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPVStone(on root: SCNNode) {
        if root.childNode(withName: "htIPVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophyLidBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPVSoil(on root: SCNNode) {
        if root.childNode(withName: "htIPVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrophyLidBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPVCloth(on root: SCNNode) {
        if root.childNode(withName: "htIPVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrophyLidBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPVBase(on root: SCNNode) {
        if root.childNode(withName: "htIPVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrophyLidBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPVShadow(on root: SCNNode) {
        if root.childNode(withName: "htIPVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrophyLidBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophyLidBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
