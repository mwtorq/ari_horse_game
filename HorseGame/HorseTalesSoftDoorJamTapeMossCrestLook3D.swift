import SceneKit
import UIKit

/// Soft HT SoftDoorJamTapeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDoorJamTapeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addESCBlooms(on: root)
        addESCStems(on: root)
        addESCLeaves(on: root)
        addESCBees(on: root)
        addESCDew(on: root)
        addESCGrass(on: root)
        addESCButterfly(on: root)
        addESCStone(on: root)
        addESCSoil(on: root)
        addESCCloth(on: root)
        addESCBase(on: root)
        addESCShadow(on: root)
        polishSoftDoorJamTapeMossCrestMaterials(on: root)
    }

    private static func addESCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htESCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDoorJamTapeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESCStems(on root: SCNNode) {
        if root.childNode(withName: "htESCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDoorJamTapeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htESCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDoorJamTapeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addESCBees(on root: SCNNode) {
        if root.childNode(withName: "htESCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDoorJamTapeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESCDew(on root: SCNNode) {
        if root.childNode(withName: "htESCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDoorJamTapeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addESCGrass(on root: SCNNode) {
        if root.childNode(withName: "htESCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDoorJamTapeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addESCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htESCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDoorJamTapeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESCStone(on root: SCNNode) {
        if root.childNode(withName: "htESCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDoorJamTapeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESCSoil(on root: SCNNode) {
        if root.childNode(withName: "htESCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDoorJamTapeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESCCloth(on root: SCNNode) {
        if root.childNode(withName: "htESCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDoorJamTapeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESCBase(on root: SCNNode) {
        if root.childNode(withName: "htESCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDoorJamTapeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESCShadow(on root: SCNNode) {
        if root.childNode(withName: "htESCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDoorJamTapeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDoorJamTapeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
