import SceneKit
import UIKit

/// Soft HT SoftWesternPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWesternPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBCYBlooms(on: root)
        addBCYStems(on: root)
        addBCYLeaves(on: root)
        addBCYBees(on: root)
        addBCYDew(on: root)
        addBCYGrass(on: root)
        addBCYButterfly(on: root)
        addBCYStone(on: root)
        addBCYSoil(on: root)
        addBCYCloth(on: root)
        addBCYBase(on: root)
        addBCYShadow(on: root)
        polishSoftWesternPadMossCrestMaterials(on: root)
    }

    private static func addBCYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBCYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWesternPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCYStems(on root: SCNNode) {
        if root.childNode(withName: "htBCYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWesternPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBCYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWesternPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBCYBees(on root: SCNNode) {
        if root.childNode(withName: "htBCYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWesternPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCYDew(on root: SCNNode) {
        if root.childNode(withName: "htBCYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWesternPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBCYGrass(on root: SCNNode) {
        if root.childNode(withName: "htBCYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWesternPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBCYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBCYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWesternPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCYStone(on root: SCNNode) {
        if root.childNode(withName: "htBCYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWesternPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCYSoil(on root: SCNNode) {
        if root.childNode(withName: "htBCYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWesternPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCYCloth(on root: SCNNode) {
        if root.childNode(withName: "htBCYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWesternPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCYBase(on root: SCNNode) {
        if root.childNode(withName: "htBCYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWesternPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCYShadow(on root: SCNNode) {
        if root.childNode(withName: "htBCYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWesternPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWesternPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
