import SceneKit
import UIKit

/// Soft HT SoftEelgrassCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEelgrassCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEppBlooms(on: root)
        addEppStems(on: root)
        addEppLeaves(on: root)
        addEppBees(on: root)
        addEppDew(on: root)
        addEppGrass(on: root)
        addEppButterfly(on: root)
        addEppStone(on: root)
        addEppSoil(on: root)
        addEppCloth(on: root)
        addEppBase(on: root)
        addEppShadow(on: root)
        polishSoftEelgrassCrestMaterials(on: root)
    }

    private static func addEppBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEppBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEppBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softEelgrassCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEppStems(on root: SCNNode) {
        if root.childNode(withName: "htEppStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEppStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softEelgrassCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEppLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEppLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEppLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softEelgrassCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEppBees(on root: SCNNode) {
        if root.childNode(withName: "htEppBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEppBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softEelgrassCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEppDew(on root: SCNNode) {
        if root.childNode(withName: "htEppDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEppDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softEelgrassCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEppGrass(on root: SCNNode) {
        if root.childNode(withName: "htEppGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEppGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softEelgrassCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEppButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEppButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEppButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softEelgrassCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEppStone(on root: SCNNode) {
        if root.childNode(withName: "htEppStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEppStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softEelgrassCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEppSoil(on root: SCNNode) {
        if root.childNode(withName: "htEppSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEppSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEelgrassCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEppCloth(on root: SCNNode) {
        if root.childNode(withName: "htEppCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEppCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEelgrassCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEppBase(on root: SCNNode) {
        if root.childNode(withName: "htEppBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEppBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEelgrassCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEppShadow(on root: SCNNode) {
        if root.childNode(withName: "htEppShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEppShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEelgrassCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEelgrassCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
