import SceneKit
import UIKit

/// Soft HT SoftPonyShoeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPonyShoeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCFUBlooms(on: root)
        addCFUStems(on: root)
        addCFULeaves(on: root)
        addCFUBees(on: root)
        addCFUDew(on: root)
        addCFUGrass(on: root)
        addCFUButterfly(on: root)
        addCFUStone(on: root)
        addCFUSoil(on: root)
        addCFUCloth(on: root)
        addCFUBase(on: root)
        addCFUShadow(on: root)
        polishSoftPonyShoeMossCrestMaterials(on: root)
    }

    private static func addCFUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCFUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFUBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPonyShoeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFUStems(on root: SCNNode) {
        if root.childNode(withName: "htCFUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFUStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPonyShoeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFULeaves(on root: SCNNode) {
        if root.childNode(withName: "htCFULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFULeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPonyShoeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCFUBees(on root: SCNNode) {
        if root.childNode(withName: "htCFUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFUBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPonyShoeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFUDew(on root: SCNNode) {
        if root.childNode(withName: "htCFUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFUDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPonyShoeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCFUGrass(on root: SCNNode) {
        if root.childNode(withName: "htCFUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFUGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPonyShoeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCFUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCFUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFUButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPonyShoeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFUStone(on root: SCNNode) {
        if root.childNode(withName: "htCFUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFUStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPonyShoeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFUSoil(on root: SCNNode) {
        if root.childNode(withName: "htCFUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFUSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPonyShoeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFUCloth(on root: SCNNode) {
        if root.childNode(withName: "htCFUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFUCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPonyShoeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFUBase(on root: SCNNode) {
        if root.childNode(withName: "htCFUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFUBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPonyShoeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFUShadow(on root: SCNNode) {
        if root.childNode(withName: "htCFUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFUShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPonyShoeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPonyShoeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
