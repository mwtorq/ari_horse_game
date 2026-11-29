import SceneKit
import UIKit

/// Soft HT SoftEarFlapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEarFlapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXyjBlooms(on: root)
        addXyjStems(on: root)
        addXyjLeaves(on: root)
        addXyjBees(on: root)
        addXyjDew(on: root)
        addXyjGrass(on: root)
        addXyjButterfly(on: root)
        addXyjStone(on: root)
        addXyjSoil(on: root)
        addXyjCloth(on: root)
        addXyjBase(on: root)
        addXyjShadow(on: root)
        polishSoftEarFlapMossCrestMaterials(on: root)
    }

    private static func addXyjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXyjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyjBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softEarFlapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXyjStems(on root: SCNNode) {
        if root.childNode(withName: "htXyjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyjStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softEarFlapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXyjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXyjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyjLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softEarFlapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXyjBees(on root: SCNNode) {
        if root.childNode(withName: "htXyjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyjBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softEarFlapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXyjDew(on root: SCNNode) {
        if root.childNode(withName: "htXyjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyjDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softEarFlapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXyjGrass(on root: SCNNode) {
        if root.childNode(withName: "htXyjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyjGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softEarFlapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXyjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXyjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyjButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softEarFlapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXyjStone(on root: SCNNode) {
        if root.childNode(withName: "htXyjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyjStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softEarFlapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXyjSoil(on root: SCNNode) {
        if root.childNode(withName: "htXyjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyjSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEarFlapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXyjCloth(on root: SCNNode) {
        if root.childNode(withName: "htXyjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyjCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEarFlapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXyjBase(on root: SCNNode) {
        if root.childNode(withName: "htXyjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyjBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEarFlapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXyjShadow(on root: SCNNode) {
        if root.childNode(withName: "htXyjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyjShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEarFlapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEarFlapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
