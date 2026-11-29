import SceneKit
import UIKit

/// Soft HT SoftSideOatsCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSideOatsCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRppBlooms(on: root)
        addRppStems(on: root)
        addRppLeaves(on: root)
        addRppBees(on: root)
        addRppDew(on: root)
        addRppGrass(on: root)
        addRppButterfly(on: root)
        addRppStone(on: root)
        addRppSoil(on: root)
        addRppCloth(on: root)
        addRppBase(on: root)
        addRppShadow(on: root)
        polishSoftSideOatsCrestMaterials(on: root)
    }

    private static func addRppBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRppBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRppBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSideOatsCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRppStems(on root: SCNNode) {
        if root.childNode(withName: "htRppStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRppStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSideOatsCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRppLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRppLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRppLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSideOatsCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRppBees(on root: SCNNode) {
        if root.childNode(withName: "htRppBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRppBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSideOatsCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRppDew(on root: SCNNode) {
        if root.childNode(withName: "htRppDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRppDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSideOatsCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRppGrass(on root: SCNNode) {
        if root.childNode(withName: "htRppGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRppGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSideOatsCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRppButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRppButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRppButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSideOatsCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRppStone(on root: SCNNode) {
        if root.childNode(withName: "htRppStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRppStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSideOatsCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRppSoil(on root: SCNNode) {
        if root.childNode(withName: "htRppSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRppSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSideOatsCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRppCloth(on root: SCNNode) {
        if root.childNode(withName: "htRppCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRppCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSideOatsCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRppBase(on root: SCNNode) {
        if root.childNode(withName: "htRppBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRppBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSideOatsCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRppShadow(on root: SCNNode) {
        if root.childNode(withName: "htRppShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRppShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSideOatsCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSideOatsCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
