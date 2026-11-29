import SceneKit
import UIKit

/// Soft HT SoftCrupperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrupperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNdwBlooms(on: root)
        addNdwStems(on: root)
        addNdwLeaves(on: root)
        addNdwBees(on: root)
        addNdwDew(on: root)
        addNdwGrass(on: root)
        addNdwButterfly(on: root)
        addNdwStone(on: root)
        addNdwSoil(on: root)
        addNdwCloth(on: root)
        addNdwBase(on: root)
        addNdwShadow(on: root)
        polishSoftCrupperMossCrestMaterials(on: root)
    }

    private static func addNdwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNdwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNdwBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrupperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNdwStems(on root: SCNNode) {
        if root.childNode(withName: "htNdwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNdwStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrupperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNdwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNdwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNdwLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrupperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNdwBees(on root: SCNNode) {
        if root.childNode(withName: "htNdwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNdwBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrupperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNdwDew(on root: SCNNode) {
        if root.childNode(withName: "htNdwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNdwDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrupperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNdwGrass(on root: SCNNode) {
        if root.childNode(withName: "htNdwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNdwGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrupperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNdwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNdwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNdwButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrupperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNdwStone(on root: SCNNode) {
        if root.childNode(withName: "htNdwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNdwStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrupperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNdwSoil(on root: SCNNode) {
        if root.childNode(withName: "htNdwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNdwSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrupperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNdwCloth(on root: SCNNode) {
        if root.childNode(withName: "htNdwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNdwCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrupperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNdwBase(on root: SCNNode) {
        if root.childNode(withName: "htNdwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNdwBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrupperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNdwShadow(on root: SCNNode) {
        if root.childNode(withName: "htNdwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNdwShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrupperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrupperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
