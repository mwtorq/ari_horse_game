import SceneKit
import UIKit

/// Soft HT SoftCircularSawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCircularSawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDDEBlooms(on: root)
        addDDEStems(on: root)
        addDDELeaves(on: root)
        addDDEBees(on: root)
        addDDEDew(on: root)
        addDDEGrass(on: root)
        addDDEButterfly(on: root)
        addDDEStone(on: root)
        addDDESoil(on: root)
        addDDECloth(on: root)
        addDDEBase(on: root)
        addDDEShadow(on: root)
        polishSoftCircularSawMossCrestMaterials(on: root)
    }

    private static func addDDEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDDEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDEBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCircularSawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDEStems(on root: SCNNode) {
        if root.childNode(withName: "htDDEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDEStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCircularSawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDELeaves(on root: SCNNode) {
        if root.childNode(withName: "htDDELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDELeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCircularSawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDDEBees(on root: SCNNode) {
        if root.childNode(withName: "htDDEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDEBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCircularSawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDEDew(on root: SCNNode) {
        if root.childNode(withName: "htDDEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDEDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCircularSawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDDEGrass(on root: SCNNode) {
        if root.childNode(withName: "htDDEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDEGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCircularSawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDDEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDDEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDEButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCircularSawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDEStone(on root: SCNNode) {
        if root.childNode(withName: "htDDEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDEStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCircularSawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDESoil(on root: SCNNode) {
        if root.childNode(withName: "htDDESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDESoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCircularSawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDECloth(on root: SCNNode) {
        if root.childNode(withName: "htDDECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDECloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCircularSawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDEBase(on root: SCNNode) {
        if root.childNode(withName: "htDDEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDEBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCircularSawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDEShadow(on root: SCNNode) {
        if root.childNode(withName: "htDDEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDEShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCircularSawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCircularSawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
