import SceneKit
import UIKit

/// Soft HT SoftOwlBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOwlBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBGYBlooms(on: root)
        addBGYStems(on: root)
        addBGYLeaves(on: root)
        addBGYBees(on: root)
        addBGYDew(on: root)
        addBGYGrass(on: root)
        addBGYButterfly(on: root)
        addBGYStone(on: root)
        addBGYSoil(on: root)
        addBGYCloth(on: root)
        addBGYBase(on: root)
        addBGYShadow(on: root)
        polishSoftOwlBoxMossCrestMaterials(on: root)
    }

    private static func addBGYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBGYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softOwlBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGYStems(on root: SCNNode) {
        if root.childNode(withName: "htBGYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softOwlBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBGYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softOwlBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBGYBees(on root: SCNNode) {
        if root.childNode(withName: "htBGYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softOwlBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGYDew(on root: SCNNode) {
        if root.childNode(withName: "htBGYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softOwlBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBGYGrass(on root: SCNNode) {
        if root.childNode(withName: "htBGYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softOwlBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBGYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBGYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softOwlBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGYStone(on root: SCNNode) {
        if root.childNode(withName: "htBGYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softOwlBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGYSoil(on root: SCNNode) {
        if root.childNode(withName: "htBGYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOwlBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGYCloth(on root: SCNNode) {
        if root.childNode(withName: "htBGYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOwlBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGYBase(on root: SCNNode) {
        if root.childNode(withName: "htBGYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOwlBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGYShadow(on root: SCNNode) {
        if root.childNode(withName: "htBGYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOwlBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOwlBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
