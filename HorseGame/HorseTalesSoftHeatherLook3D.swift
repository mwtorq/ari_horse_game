import SceneKit
import UIKit

/// Soft HT SoftHeather accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeatherLook3D {

    static func applyAll(on root: SCNNode) {
        addHthBlooms(on: root)
        addHthStems(on: root)
        addHthLeaves(on: root)
        addHthBees(on: root)
        addHthDew(on: root)
        addHthGrass(on: root)
        addHthButterfly(on: root)
        addHthStone(on: root)
        addHthSoil(on: root)
        addHthCloth(on: root)
        addHthBase(on: root)
        addHthShadow(on: root)
        polishSoftHeatherMaterials(on: root)
    }

    private static func addHthBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHthBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHthBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeatherBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHthStems(on root: SCNNode) {
        if root.childNode(withName: "htHthStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHthStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeatherStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHthLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHthLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHthLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeatherLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHthBees(on root: SCNNode) {
        if root.childNode(withName: "htHthBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHthBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeatherBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHthDew(on root: SCNNode) {
        if root.childNode(withName: "htHthDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHthDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeatherDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHthGrass(on root: SCNNode) {
        if root.childNode(withName: "htHthGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHthGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeatherGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHthButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHthButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHthButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeatherButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHthStone(on root: SCNNode) {
        if root.childNode(withName: "htHthStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHthStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeatherStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHthSoil(on root: SCNNode) {
        if root.childNode(withName: "htHthSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHthSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHeatherSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHthCloth(on root: SCNNode) {
        if root.childNode(withName: "htHthCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHthCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHeatherCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHthBase(on root: SCNNode) {
        if root.childNode(withName: "htHthBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHthBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHeatherBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHthShadow(on root: SCNNode) {
        if root.childNode(withName: "htHthShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHthShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHeatherShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeatherMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
