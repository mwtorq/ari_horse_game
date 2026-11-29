import SceneKit
import UIKit

/// Soft HT SoftBasinWrenchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBasinWrenchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCWCBlooms(on: root)
        addCWCStems(on: root)
        addCWCLeaves(on: root)
        addCWCBees(on: root)
        addCWCDew(on: root)
        addCWCGrass(on: root)
        addCWCButterfly(on: root)
        addCWCStone(on: root)
        addCWCSoil(on: root)
        addCWCCloth(on: root)
        addCWCBase(on: root)
        addCWCShadow(on: root)
        polishSoftBasinWrenchMossCrestMaterials(on: root)
    }

    private static func addCWCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCWCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWCBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBasinWrenchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWCStems(on root: SCNNode) {
        if root.childNode(withName: "htCWCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWCStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBasinWrenchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCWCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWCLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBasinWrenchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCWCBees(on root: SCNNode) {
        if root.childNode(withName: "htCWCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWCBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBasinWrenchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWCDew(on root: SCNNode) {
        if root.childNode(withName: "htCWCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWCDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBasinWrenchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCWCGrass(on root: SCNNode) {
        if root.childNode(withName: "htCWCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWCGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBasinWrenchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCWCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCWCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWCButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBasinWrenchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWCStone(on root: SCNNode) {
        if root.childNode(withName: "htCWCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWCStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBasinWrenchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWCSoil(on root: SCNNode) {
        if root.childNode(withName: "htCWCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWCSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBasinWrenchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWCCloth(on root: SCNNode) {
        if root.childNode(withName: "htCWCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWCCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBasinWrenchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWCBase(on root: SCNNode) {
        if root.childNode(withName: "htCWCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWCBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBasinWrenchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWCShadow(on root: SCNNode) {
        if root.childNode(withName: "htCWCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWCShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBasinWrenchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBasinWrenchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
