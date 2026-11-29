import SceneKit
import UIKit

/// Soft HT SoftBarnHoseReelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnHoseReelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGOVBlooms(on: root)
        addGOVStems(on: root)
        addGOVLeaves(on: root)
        addGOVBees(on: root)
        addGOVDew(on: root)
        addGOVGrass(on: root)
        addGOVButterfly(on: root)
        addGOVStone(on: root)
        addGOVSoil(on: root)
        addGOVCloth(on: root)
        addGOVBase(on: root)
        addGOVShadow(on: root)
        polishSoftBarnHoseReelMossCrestMaterials(on: root)
    }

    private static func addGOVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGOVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnHoseReelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOVStems(on root: SCNNode) {
        if root.childNode(withName: "htGOVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnHoseReelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGOVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnHoseReelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGOVBees(on root: SCNNode) {
        if root.childNode(withName: "htGOVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnHoseReelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOVDew(on root: SCNNode) {
        if root.childNode(withName: "htGOVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnHoseReelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGOVGrass(on root: SCNNode) {
        if root.childNode(withName: "htGOVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnHoseReelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGOVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGOVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnHoseReelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOVStone(on root: SCNNode) {
        if root.childNode(withName: "htGOVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnHoseReelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOVSoil(on root: SCNNode) {
        if root.childNode(withName: "htGOVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnHoseReelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOVCloth(on root: SCNNode) {
        if root.childNode(withName: "htGOVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnHoseReelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOVBase(on root: SCNNode) {
        if root.childNode(withName: "htGOVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnHoseReelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOVShadow(on root: SCNNode) {
        if root.childNode(withName: "htGOVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnHoseReelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnHoseReelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
