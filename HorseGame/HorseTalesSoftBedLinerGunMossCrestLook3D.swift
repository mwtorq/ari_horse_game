import SceneKit
import UIKit

/// Soft HT SoftBedLinerGunMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBedLinerGunMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEOJBlooms(on: root)
        addEOJStems(on: root)
        addEOJLeaves(on: root)
        addEOJBees(on: root)
        addEOJDew(on: root)
        addEOJGrass(on: root)
        addEOJButterfly(on: root)
        addEOJStone(on: root)
        addEOJSoil(on: root)
        addEOJCloth(on: root)
        addEOJBase(on: root)
        addEOJShadow(on: root)
        polishSoftBedLinerGunMossCrestMaterials(on: root)
    }

    private static func addEOJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEOJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBedLinerGunMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOJStems(on root: SCNNode) {
        if root.childNode(withName: "htEOJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBedLinerGunMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEOJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBedLinerGunMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEOJBees(on root: SCNNode) {
        if root.childNode(withName: "htEOJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBedLinerGunMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOJDew(on root: SCNNode) {
        if root.childNode(withName: "htEOJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBedLinerGunMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEOJGrass(on root: SCNNode) {
        if root.childNode(withName: "htEOJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBedLinerGunMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEOJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEOJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBedLinerGunMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOJStone(on root: SCNNode) {
        if root.childNode(withName: "htEOJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBedLinerGunMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOJSoil(on root: SCNNode) {
        if root.childNode(withName: "htEOJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBedLinerGunMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOJCloth(on root: SCNNode) {
        if root.childNode(withName: "htEOJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBedLinerGunMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOJBase(on root: SCNNode) {
        if root.childNode(withName: "htEOJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBedLinerGunMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOJShadow(on root: SCNNode) {
        if root.childNode(withName: "htEOJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBedLinerGunMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBedLinerGunMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
