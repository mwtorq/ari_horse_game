import SceneKit
import UIKit

/// Soft HT SoftTieWhiteBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTieWhiteBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIMCBlooms(on: root)
        addIMCStems(on: root)
        addIMCLeaves(on: root)
        addIMCBees(on: root)
        addIMCDew(on: root)
        addIMCGrass(on: root)
        addIMCButterfly(on: root)
        addIMCStone(on: root)
        addIMCSoil(on: root)
        addIMCCloth(on: root)
        addIMCBase(on: root)
        addIMCShadow(on: root)
        polishSoftTieWhiteBarnMossCrestMaterials(on: root)
    }

    private static func addIMCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIMCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTieWhiteBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMCStems(on root: SCNNode) {
        if root.childNode(withName: "htIMCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTieWhiteBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIMCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTieWhiteBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIMCBees(on root: SCNNode) {
        if root.childNode(withName: "htIMCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTieWhiteBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMCDew(on root: SCNNode) {
        if root.childNode(withName: "htIMCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTieWhiteBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIMCGrass(on root: SCNNode) {
        if root.childNode(withName: "htIMCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTieWhiteBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIMCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIMCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTieWhiteBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMCStone(on root: SCNNode) {
        if root.childNode(withName: "htIMCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTieWhiteBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMCSoil(on root: SCNNode) {
        if root.childNode(withName: "htIMCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTieWhiteBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMCCloth(on root: SCNNode) {
        if root.childNode(withName: "htIMCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTieWhiteBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMCBase(on root: SCNNode) {
        if root.childNode(withName: "htIMCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTieWhiteBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMCShadow(on root: SCNNode) {
        if root.childNode(withName: "htIMCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTieWhiteBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTieWhiteBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
