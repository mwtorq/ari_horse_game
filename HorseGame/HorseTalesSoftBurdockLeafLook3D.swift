import SceneKit
import UIKit

/// Soft HT SoftBurdockLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBurdockLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addBrlBlooms(on: root)
        addBrlStems(on: root)
        addBrlLeaves(on: root)
        addBrlBees(on: root)
        addBrlDew(on: root)
        addBrlGrass(on: root)
        addBrlButterfly(on: root)
        addBrlStone(on: root)
        addBrlSoil(on: root)
        addBrlCloth(on: root)
        addBrlBase(on: root)
        addBrlShadow(on: root)
        polishSoftBurdockLeafMaterials(on: root)
    }

    private static func addBrlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBrlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrlBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBurdockLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBrlStems(on root: SCNNode) {
        if root.childNode(withName: "htBrlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrlStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBurdockLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBrlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBrlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrlLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBurdockLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.41)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBrlBees(on root: SCNNode) {
        if root.childNode(withName: "htBrlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrlBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBurdockLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.56)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBrlDew(on root: SCNNode) {
        if root.childNode(withName: "htBrlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrlDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBurdockLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.51)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBrlGrass(on root: SCNNode) {
        if root.childNode(withName: "htBrlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrlGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBurdockLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.36)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBrlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBrlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrlButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBurdockLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBrlStone(on root: SCNNode) {
        if root.childNode(withName: "htBrlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrlStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBurdockLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.61)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBrlSoil(on root: SCNNode) {
        if root.childNode(withName: "htBrlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrlSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBurdockLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBrlCloth(on root: SCNNode) {
        if root.childNode(withName: "htBrlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrlCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBurdockLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBrlBase(on root: SCNNode) {
        if root.childNode(withName: "htBrlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrlBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBurdockLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBrlShadow(on root: SCNNode) {
        if root.childNode(withName: "htBrlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrlShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBurdockLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBurdockLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
