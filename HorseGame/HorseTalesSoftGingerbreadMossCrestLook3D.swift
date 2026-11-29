import SceneKit
import UIKit

/// Soft HT SoftGingerbreadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGingerbreadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFyjBlooms(on: root)
        addFyjStems(on: root)
        addFyjLeaves(on: root)
        addFyjBees(on: root)
        addFyjDew(on: root)
        addFyjGrass(on: root)
        addFyjButterfly(on: root)
        addFyjStone(on: root)
        addFyjSoil(on: root)
        addFyjCloth(on: root)
        addFyjBase(on: root)
        addFyjShadow(on: root)
        polishSoftGingerbreadMossCrestMaterials(on: root)
    }

    private static func addFyjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFyjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyjBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softGingerbreadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFyjStems(on root: SCNNode) {
        if root.childNode(withName: "htFyjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyjStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softGingerbreadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFyjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFyjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyjLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softGingerbreadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFyjBees(on root: SCNNode) {
        if root.childNode(withName: "htFyjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyjBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softGingerbreadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFyjDew(on root: SCNNode) {
        if root.childNode(withName: "htFyjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyjDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softGingerbreadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFyjGrass(on root: SCNNode) {
        if root.childNode(withName: "htFyjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyjGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softGingerbreadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFyjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFyjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyjButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softGingerbreadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFyjStone(on root: SCNNode) {
        if root.childNode(withName: "htFyjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyjStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softGingerbreadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFyjSoil(on root: SCNNode) {
        if root.childNode(withName: "htFyjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyjSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGingerbreadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFyjCloth(on root: SCNNode) {
        if root.childNode(withName: "htFyjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyjCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGingerbreadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFyjBase(on root: SCNNode) {
        if root.childNode(withName: "htFyjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyjBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGingerbreadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFyjShadow(on root: SCNNode) {
        if root.childNode(withName: "htFyjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyjShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGingerbreadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGingerbreadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
