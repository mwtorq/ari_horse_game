import SceneKit
import UIKit

/// Soft HT SoftCrupperPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrupperPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBVYBlooms(on: root)
        addBVYStems(on: root)
        addBVYLeaves(on: root)
        addBVYBees(on: root)
        addBVYDew(on: root)
        addBVYGrass(on: root)
        addBVYButterfly(on: root)
        addBVYStone(on: root)
        addBVYSoil(on: root)
        addBVYCloth(on: root)
        addBVYBase(on: root)
        addBVYShadow(on: root)
        polishSoftCrupperPadMossCrestMaterials(on: root)
    }

    private static func addBVYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBVYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVYBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrupperPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVYStems(on root: SCNNode) {
        if root.childNode(withName: "htBVYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVYStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrupperPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBVYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVYLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrupperPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBVYBees(on root: SCNNode) {
        if root.childNode(withName: "htBVYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVYBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrupperPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVYDew(on root: SCNNode) {
        if root.childNode(withName: "htBVYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVYDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrupperPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBVYGrass(on root: SCNNode) {
        if root.childNode(withName: "htBVYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVYGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrupperPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBVYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBVYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVYButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrupperPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVYStone(on root: SCNNode) {
        if root.childNode(withName: "htBVYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVYStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrupperPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVYSoil(on root: SCNNode) {
        if root.childNode(withName: "htBVYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVYSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrupperPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVYCloth(on root: SCNNode) {
        if root.childNode(withName: "htBVYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVYCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrupperPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVYBase(on root: SCNNode) {
        if root.childNode(withName: "htBVYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVYBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrupperPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVYShadow(on root: SCNNode) {
        if root.childNode(withName: "htBVYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVYShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrupperPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrupperPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
