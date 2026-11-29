import SceneKit
import UIKit

/// Soft HT SoftBurdockSeedLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBurdockSeedLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addBskBlooms(on: root)
        addBskStems(on: root)
        addBskLeaves(on: root)
        addBskBees(on: root)
        addBskDew(on: root)
        addBskGrass(on: root)
        addBskButterfly(on: root)
        addBskStone(on: root)
        addBskSoil(on: root)
        addBskCloth(on: root)
        addBskBase(on: root)
        addBskShadow(on: root)
        polishSoftBurdockSeedLeafMaterials(on: root)
    }

    private static func addBskBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBskBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBskBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBurdockSeedLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBskStems(on root: SCNNode) {
        if root.childNode(withName: "htBskStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBskStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBurdockSeedLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBskLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBskLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBskLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBurdockSeedLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.56)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBskBees(on root: SCNNode) {
        if root.childNode(withName: "htBskBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBskBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBurdockSeedLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBskDew(on root: SCNNode) {
        if root.childNode(withName: "htBskDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBskDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBurdockSeedLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.66)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBskGrass(on root: SCNNode) {
        if root.childNode(withName: "htBskGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBskGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBurdockSeedLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.51)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBskButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBskButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBskButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBurdockSeedLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.76)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBskStone(on root: SCNNode) {
        if root.childNode(withName: "htBskStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBskStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBurdockSeedLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.76)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBskSoil(on root: SCNNode) {
        if root.childNode(withName: "htBskSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBskSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBurdockSeedLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBskCloth(on root: SCNNode) {
        if root.childNode(withName: "htBskCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBskCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBurdockSeedLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBskBase(on root: SCNNode) {
        if root.childNode(withName: "htBskBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBskBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBurdockSeedLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBskShadow(on root: SCNNode) {
        if root.childNode(withName: "htBskShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBskShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBurdockSeedLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBurdockSeedLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
