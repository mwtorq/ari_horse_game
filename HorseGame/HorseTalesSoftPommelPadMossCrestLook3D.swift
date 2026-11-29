import SceneKit
import UIKit

/// Soft HT SoftPommelPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPommelPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBUYBlooms(on: root)
        addBUYStems(on: root)
        addBUYLeaves(on: root)
        addBUYBees(on: root)
        addBUYDew(on: root)
        addBUYGrass(on: root)
        addBUYButterfly(on: root)
        addBUYStone(on: root)
        addBUYSoil(on: root)
        addBUYCloth(on: root)
        addBUYBase(on: root)
        addBUYShadow(on: root)
        polishSoftPommelPadMossCrestMaterials(on: root)
    }

    private static func addBUYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBUYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUYBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPommelPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUYStems(on root: SCNNode) {
        if root.childNode(withName: "htBUYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUYStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPommelPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBUYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUYLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPommelPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBUYBees(on root: SCNNode) {
        if root.childNode(withName: "htBUYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUYBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPommelPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUYDew(on root: SCNNode) {
        if root.childNode(withName: "htBUYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUYDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPommelPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBUYGrass(on root: SCNNode) {
        if root.childNode(withName: "htBUYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUYGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPommelPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBUYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBUYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUYButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPommelPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUYStone(on root: SCNNode) {
        if root.childNode(withName: "htBUYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUYStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPommelPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUYSoil(on root: SCNNode) {
        if root.childNode(withName: "htBUYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUYSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPommelPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUYCloth(on root: SCNNode) {
        if root.childNode(withName: "htBUYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUYCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPommelPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUYBase(on root: SCNNode) {
        if root.childNode(withName: "htBUYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUYBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPommelPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUYShadow(on root: SCNNode) {
        if root.childNode(withName: "htBUYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUYShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPommelPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPommelPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
