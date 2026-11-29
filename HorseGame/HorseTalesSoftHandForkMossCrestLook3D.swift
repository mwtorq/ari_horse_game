import SceneKit
import UIKit

/// Soft HT SoftHandForkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHandForkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDMCBlooms(on: root)
        addDMCStems(on: root)
        addDMCLeaves(on: root)
        addDMCBees(on: root)
        addDMCDew(on: root)
        addDMCGrass(on: root)
        addDMCButterfly(on: root)
        addDMCStone(on: root)
        addDMCSoil(on: root)
        addDMCCloth(on: root)
        addDMCBase(on: root)
        addDMCShadow(on: root)
        polishSoftHandForkMossCrestMaterials(on: root)
    }

    private static func addDMCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDMCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMCBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHandForkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMCStems(on root: SCNNode) {
        if root.childNode(withName: "htDMCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMCStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHandForkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDMCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMCLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHandForkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDMCBees(on root: SCNNode) {
        if root.childNode(withName: "htDMCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMCBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHandForkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMCDew(on root: SCNNode) {
        if root.childNode(withName: "htDMCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMCDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHandForkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDMCGrass(on root: SCNNode) {
        if root.childNode(withName: "htDMCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMCGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHandForkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDMCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDMCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMCButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHandForkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMCStone(on root: SCNNode) {
        if root.childNode(withName: "htDMCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMCStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHandForkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMCSoil(on root: SCNNode) {
        if root.childNode(withName: "htDMCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMCSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHandForkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMCCloth(on root: SCNNode) {
        if root.childNode(withName: "htDMCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMCCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHandForkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMCBase(on root: SCNNode) {
        if root.childNode(withName: "htDMCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMCBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHandForkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMCShadow(on root: SCNNode) {
        if root.childNode(withName: "htDMCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMCShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHandForkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHandForkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
