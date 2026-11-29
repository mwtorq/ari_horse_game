import SceneKit
import UIKit

/// Soft HT SoftTwistingWrenchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTwistingWrenchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCDYBlooms(on: root)
        addCDYStems(on: root)
        addCDYLeaves(on: root)
        addCDYBees(on: root)
        addCDYDew(on: root)
        addCDYGrass(on: root)
        addCDYButterfly(on: root)
        addCDYStone(on: root)
        addCDYSoil(on: root)
        addCDYCloth(on: root)
        addCDYBase(on: root)
        addCDYShadow(on: root)
        polishSoftTwistingWrenchMossCrestMaterials(on: root)
    }

    private static func addCDYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCDYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDYBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTwistingWrenchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDYStems(on root: SCNNode) {
        if root.childNode(withName: "htCDYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDYStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTwistingWrenchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCDYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDYLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTwistingWrenchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCDYBees(on root: SCNNode) {
        if root.childNode(withName: "htCDYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDYBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTwistingWrenchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDYDew(on root: SCNNode) {
        if root.childNode(withName: "htCDYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDYDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTwistingWrenchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCDYGrass(on root: SCNNode) {
        if root.childNode(withName: "htCDYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDYGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTwistingWrenchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCDYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCDYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDYButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTwistingWrenchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDYStone(on root: SCNNode) {
        if root.childNode(withName: "htCDYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDYStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTwistingWrenchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDYSoil(on root: SCNNode) {
        if root.childNode(withName: "htCDYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDYSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTwistingWrenchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDYCloth(on root: SCNNode) {
        if root.childNode(withName: "htCDYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDYCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTwistingWrenchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDYBase(on root: SCNNode) {
        if root.childNode(withName: "htCDYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDYBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTwistingWrenchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDYShadow(on root: SCNNode) {
        if root.childNode(withName: "htCDYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDYShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTwistingWrenchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTwistingWrenchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
