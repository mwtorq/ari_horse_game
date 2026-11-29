import SceneKit
import UIKit

/// Soft HT SoftPaintLinerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPaintLinerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDIKBlooms(on: root)
        addDIKStems(on: root)
        addDIKLeaves(on: root)
        addDIKBees(on: root)
        addDIKDew(on: root)
        addDIKGrass(on: root)
        addDIKButterfly(on: root)
        addDIKStone(on: root)
        addDIKSoil(on: root)
        addDIKCloth(on: root)
        addDIKBase(on: root)
        addDIKShadow(on: root)
        polishSoftPaintLinerMossCrestMaterials(on: root)
    }

    private static func addDIKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDIKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIKBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPaintLinerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIKStems(on root: SCNNode) {
        if root.childNode(withName: "htDIKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIKStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPaintLinerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDIKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIKLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPaintLinerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDIKBees(on root: SCNNode) {
        if root.childNode(withName: "htDIKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIKBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPaintLinerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIKDew(on root: SCNNode) {
        if root.childNode(withName: "htDIKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIKDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPaintLinerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDIKGrass(on root: SCNNode) {
        if root.childNode(withName: "htDIKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIKGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPaintLinerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDIKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDIKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIKButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPaintLinerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIKStone(on root: SCNNode) {
        if root.childNode(withName: "htDIKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIKStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPaintLinerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIKSoil(on root: SCNNode) {
        if root.childNode(withName: "htDIKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIKSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPaintLinerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIKCloth(on root: SCNNode) {
        if root.childNode(withName: "htDIKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIKCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPaintLinerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIKBase(on root: SCNNode) {
        if root.childNode(withName: "htDIKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIKBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPaintLinerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIKShadow(on root: SCNNode) {
        if root.childNode(withName: "htDIKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIKShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPaintLinerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPaintLinerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
