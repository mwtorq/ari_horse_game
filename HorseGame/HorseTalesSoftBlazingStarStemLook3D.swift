import SceneKit
import UIKit

/// Soft HT SoftBlazingStarStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlazingStarStemLook3D {

    static func applyAll(on root: SCNNode) {
        addBztBlooms(on: root)
        addBztStems(on: root)
        addBztLeaves(on: root)
        addBztBees(on: root)
        addBztDew(on: root)
        addBztGrass(on: root)
        addBztButterfly(on: root)
        addBztStone(on: root)
        addBztSoil(on: root)
        addBztCloth(on: root)
        addBztBase(on: root)
        addBztShadow(on: root)
        polishSoftBlazingStarStemMaterials(on: root)
    }

    private static func addBztBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBztBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBztBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlazingStarStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBztStems(on root: SCNNode) {
        if root.childNode(withName: "htBztStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBztStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlazingStarStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBztLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBztLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBztLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlazingStarStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.48)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBztBees(on root: SCNNode) {
        if root.childNode(withName: "htBztBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBztBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlazingStarStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBztDew(on root: SCNNode) {
        if root.childNode(withName: "htBztDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBztDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlazingStarStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.58)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBztGrass(on root: SCNNode) {
        if root.childNode(withName: "htBztGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBztGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlazingStarStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.43)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBztButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBztButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBztButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlazingStarStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBztStone(on root: SCNNode) {
        if root.childNode(withName: "htBztStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBztStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlazingStarStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.68)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBztSoil(on root: SCNNode) {
        if root.childNode(withName: "htBztSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBztSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlazingStarStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBztCloth(on root: SCNNode) {
        if root.childNode(withName: "htBztCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBztCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlazingStarStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBztBase(on root: SCNNode) {
        if root.childNode(withName: "htBztBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBztBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlazingStarStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBztShadow(on root: SCNNode) {
        if root.childNode(withName: "htBztShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBztShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlazingStarStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlazingStarStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
