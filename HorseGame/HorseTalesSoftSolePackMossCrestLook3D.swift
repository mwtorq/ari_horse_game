import SceneKit
import UIKit

/// Soft HT SoftSolePackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSolePackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCJEBlooms(on: root)
        addCJEStems(on: root)
        addCJELeaves(on: root)
        addCJEBees(on: root)
        addCJEDew(on: root)
        addCJEGrass(on: root)
        addCJEButterfly(on: root)
        addCJEStone(on: root)
        addCJESoil(on: root)
        addCJECloth(on: root)
        addCJEBase(on: root)
        addCJEShadow(on: root)
        polishSoftSolePackMossCrestMaterials(on: root)
    }

    private static func addCJEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCJEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJEBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSolePackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJEStems(on root: SCNNode) {
        if root.childNode(withName: "htCJEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJEStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSolePackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJELeaves(on root: SCNNode) {
        if root.childNode(withName: "htCJELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJELeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSolePackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCJEBees(on root: SCNNode) {
        if root.childNode(withName: "htCJEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJEBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSolePackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJEDew(on root: SCNNode) {
        if root.childNode(withName: "htCJEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJEDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSolePackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCJEGrass(on root: SCNNode) {
        if root.childNode(withName: "htCJEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJEGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSolePackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCJEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCJEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJEButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSolePackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJEStone(on root: SCNNode) {
        if root.childNode(withName: "htCJEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJEStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSolePackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJESoil(on root: SCNNode) {
        if root.childNode(withName: "htCJESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJESoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSolePackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJECloth(on root: SCNNode) {
        if root.childNode(withName: "htCJECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJECloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSolePackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJEBase(on root: SCNNode) {
        if root.childNode(withName: "htCJEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJEBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSolePackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJEShadow(on root: SCNNode) {
        if root.childNode(withName: "htCJEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJEShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSolePackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSolePackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
