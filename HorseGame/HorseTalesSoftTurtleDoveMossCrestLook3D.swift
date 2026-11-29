import SceneKit
import UIKit

/// Soft HT SoftTurtleDoveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTurtleDoveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBMYBlooms(on: root)
        addBMYStems(on: root)
        addBMYLeaves(on: root)
        addBMYBees(on: root)
        addBMYDew(on: root)
        addBMYGrass(on: root)
        addBMYButterfly(on: root)
        addBMYStone(on: root)
        addBMYSoil(on: root)
        addBMYCloth(on: root)
        addBMYBase(on: root)
        addBMYShadow(on: root)
        polishSoftTurtleDoveMossCrestMaterials(on: root)
    }

    private static func addBMYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBMYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTurtleDoveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMYStems(on root: SCNNode) {
        if root.childNode(withName: "htBMYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTurtleDoveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBMYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTurtleDoveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBMYBees(on root: SCNNode) {
        if root.childNode(withName: "htBMYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTurtleDoveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMYDew(on root: SCNNode) {
        if root.childNode(withName: "htBMYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTurtleDoveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBMYGrass(on root: SCNNode) {
        if root.childNode(withName: "htBMYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTurtleDoveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBMYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBMYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTurtleDoveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMYStone(on root: SCNNode) {
        if root.childNode(withName: "htBMYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTurtleDoveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMYSoil(on root: SCNNode) {
        if root.childNode(withName: "htBMYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTurtleDoveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMYCloth(on root: SCNNode) {
        if root.childNode(withName: "htBMYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTurtleDoveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMYBase(on root: SCNNode) {
        if root.childNode(withName: "htBMYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTurtleDoveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMYShadow(on root: SCNNode) {
        if root.childNode(withName: "htBMYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTurtleDoveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTurtleDoveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
