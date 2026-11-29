import SceneKit
import UIKit

/// Soft HT SoftWidgeongrassCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWidgeongrassCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDppBlooms(on: root)
        addDppStems(on: root)
        addDppLeaves(on: root)
        addDppBees(on: root)
        addDppDew(on: root)
        addDppGrass(on: root)
        addDppButterfly(on: root)
        addDppStone(on: root)
        addDppSoil(on: root)
        addDppCloth(on: root)
        addDppBase(on: root)
        addDppShadow(on: root)
        polishSoftWidgeongrassCrestMaterials(on: root)
    }

    private static func addDppBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDppBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDppBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWidgeongrassCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDppStems(on root: SCNNode) {
        if root.childNode(withName: "htDppStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDppStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWidgeongrassCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDppLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDppLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDppLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWidgeongrassCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDppBees(on root: SCNNode) {
        if root.childNode(withName: "htDppBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDppBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWidgeongrassCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDppDew(on root: SCNNode) {
        if root.childNode(withName: "htDppDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDppDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWidgeongrassCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDppGrass(on root: SCNNode) {
        if root.childNode(withName: "htDppGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDppGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWidgeongrassCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDppButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDppButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDppButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWidgeongrassCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDppStone(on root: SCNNode) {
        if root.childNode(withName: "htDppStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDppStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWidgeongrassCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDppSoil(on root: SCNNode) {
        if root.childNode(withName: "htDppSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDppSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWidgeongrassCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDppCloth(on root: SCNNode) {
        if root.childNode(withName: "htDppCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDppCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWidgeongrassCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDppBase(on root: SCNNode) {
        if root.childNode(withName: "htDppBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDppBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWidgeongrassCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDppShadow(on root: SCNNode) {
        if root.childNode(withName: "htDppShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDppShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWidgeongrassCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWidgeongrassCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
