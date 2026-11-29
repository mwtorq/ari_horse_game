import SceneKit
import UIKit

/// Soft HT SoftIndiangrassMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIndiangrassMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFbyBlooms(on: root)
        addFbyStems(on: root)
        addFbyLeaves(on: root)
        addFbyBees(on: root)
        addFbyDew(on: root)
        addFbyGrass(on: root)
        addFbyButterfly(on: root)
        addFbyStone(on: root)
        addFbySoil(on: root)
        addFbyCloth(on: root)
        addFbyBase(on: root)
        addFbyShadow(on: root)
        polishSoftIndiangrassMossCrestMaterials(on: root)
    }

    private static func addFbyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFbyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbyBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softIndiangrassMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFbyStems(on root: SCNNode) {
        if root.childNode(withName: "htFbyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbyStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softIndiangrassMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFbyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFbyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbyLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softIndiangrassMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFbyBees(on root: SCNNode) {
        if root.childNode(withName: "htFbyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbyBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softIndiangrassMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFbyDew(on root: SCNNode) {
        if root.childNode(withName: "htFbyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbyDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softIndiangrassMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFbyGrass(on root: SCNNode) {
        if root.childNode(withName: "htFbyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbyGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softIndiangrassMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFbyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFbyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbyButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softIndiangrassMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFbyStone(on root: SCNNode) {
        if root.childNode(withName: "htFbyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbyStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softIndiangrassMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFbySoil(on root: SCNNode) {
        if root.childNode(withName: "htFbySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbySoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIndiangrassMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFbyCloth(on root: SCNNode) {
        if root.childNode(withName: "htFbyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbyCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIndiangrassMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFbyBase(on root: SCNNode) {
        if root.childNode(withName: "htFbyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbyBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIndiangrassMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFbyShadow(on root: SCNNode) {
        if root.childNode(withName: "htFbyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbyShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIndiangrassMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIndiangrassMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
