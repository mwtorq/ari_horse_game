import SceneKit
import UIKit

/// Soft HT SoftGnatcatcherMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGnatcatcherMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBIYBlooms(on: root)
        addBIYStems(on: root)
        addBIYLeaves(on: root)
        addBIYBees(on: root)
        addBIYDew(on: root)
        addBIYGrass(on: root)
        addBIYButterfly(on: root)
        addBIYStone(on: root)
        addBIYSoil(on: root)
        addBIYCloth(on: root)
        addBIYBase(on: root)
        addBIYShadow(on: root)
        polishSoftGnatcatcherMossCrestMaterials(on: root)
    }

    private static func addBIYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBIYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGnatcatcherMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIYStems(on root: SCNNode) {
        if root.childNode(withName: "htBIYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGnatcatcherMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBIYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGnatcatcherMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBIYBees(on root: SCNNode) {
        if root.childNode(withName: "htBIYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGnatcatcherMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIYDew(on root: SCNNode) {
        if root.childNode(withName: "htBIYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGnatcatcherMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBIYGrass(on root: SCNNode) {
        if root.childNode(withName: "htBIYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGnatcatcherMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBIYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBIYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGnatcatcherMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIYStone(on root: SCNNode) {
        if root.childNode(withName: "htBIYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGnatcatcherMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIYSoil(on root: SCNNode) {
        if root.childNode(withName: "htBIYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGnatcatcherMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIYCloth(on root: SCNNode) {
        if root.childNode(withName: "htBIYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGnatcatcherMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIYBase(on root: SCNNode) {
        if root.childNode(withName: "htBIYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGnatcatcherMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIYShadow(on root: SCNNode) {
        if root.childNode(withName: "htBIYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGnatcatcherMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGnatcatcherMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
