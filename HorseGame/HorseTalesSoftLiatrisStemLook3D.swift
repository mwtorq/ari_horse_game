import SceneKit
import UIKit

/// Soft HT SoftLiatrisStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLiatrisStemLook3D {

    static func applyAll(on root: SCNNode) {
        addLisBlooms(on: root)
        addLisStems(on: root)
        addLisLeaves(on: root)
        addLisBees(on: root)
        addLisDew(on: root)
        addLisGrass(on: root)
        addLisButterfly(on: root)
        addLisStone(on: root)
        addLisSoil(on: root)
        addLisCloth(on: root)
        addLisBase(on: root)
        addLisShadow(on: root)
        polishSoftLiatrisStemMaterials(on: root)
    }

    private static func addLisBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLisBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLisBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLiatrisStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLisStems(on root: SCNNode) {
        if root.childNode(withName: "htLisStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLisStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLiatrisStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLisLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLisLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLisLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLiatrisStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.43)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLisBees(on root: SCNNode) {
        if root.childNode(withName: "htLisBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLisBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLiatrisStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.58)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLisDew(on root: SCNNode) {
        if root.childNode(withName: "htLisDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLisDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLiatrisStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.53)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLisGrass(on root: SCNNode) {
        if root.childNode(withName: "htLisGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLisGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLiatrisStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.38)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLisButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLisButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLisButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLiatrisStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLisStone(on root: SCNNode) {
        if root.childNode(withName: "htLisStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLisStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLiatrisStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.63)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLisSoil(on root: SCNNode) {
        if root.childNode(withName: "htLisSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLisSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLiatrisStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLisCloth(on root: SCNNode) {
        if root.childNode(withName: "htLisCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLisCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLiatrisStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLisBase(on root: SCNNode) {
        if root.childNode(withName: "htLisBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLisBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLiatrisStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLisShadow(on root: SCNNode) {
        if root.childNode(withName: "htLisShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLisShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLiatrisStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLiatrisStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
