import SceneKit
import UIKit

/// Soft HT SoftNumberClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIMXBlooms(on: root)
        addIMXStems(on: root)
        addIMXLeaves(on: root)
        addIMXBees(on: root)
        addIMXDew(on: root)
        addIMXGrass(on: root)
        addIMXButterfly(on: root)
        addIMXStone(on: root)
        addIMXSoil(on: root)
        addIMXCloth(on: root)
        addIMXBase(on: root)
        addIMXShadow(on: root)
        polishSoftNumberClockBarnMossCrestMaterials(on: root)
    }

    private static func addIMXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIMXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMXStems(on root: SCNNode) {
        if root.childNode(withName: "htIMXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIMXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIMXBees(on root: SCNNode) {
        if root.childNode(withName: "htIMXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMXDew(on root: SCNNode) {
        if root.childNode(withName: "htIMXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIMXGrass(on root: SCNNode) {
        if root.childNode(withName: "htIMXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIMXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIMXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMXStone(on root: SCNNode) {
        if root.childNode(withName: "htIMXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMXSoil(on root: SCNNode) {
        if root.childNode(withName: "htIMXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNumberClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMXCloth(on root: SCNNode) {
        if root.childNode(withName: "htIMXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNumberClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMXBase(on root: SCNNode) {
        if root.childNode(withName: "htIMXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNumberClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMXShadow(on root: SCNNode) {
        if root.childNode(withName: "htIMXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNumberClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
