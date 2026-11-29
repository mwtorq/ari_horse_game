import SceneKit
import UIKit

/// Soft HT SoftPoplar accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPoplarLook3D {

    static func applyAll(on root: SCNNode) {
        addSppBlooms(on: root)
        addSppStems(on: root)
        addSppLeaves(on: root)
        addSppBees(on: root)
        addSppDew(on: root)
        addSppGrass(on: root)
        addSppButterfly(on: root)
        addSppStone(on: root)
        addSppSoil(on: root)
        addSppCloth(on: root)
        addSppBase(on: root)
        addSppShadow(on: root)
        polishSoftPoplarMaterials(on: root)
    }

    private static func addSppBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSppBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSppBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPoplarBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSppStems(on root: SCNNode) {
        if root.childNode(withName: "htSppStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSppStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPoplarStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSppLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSppLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSppLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPoplarLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSppBees(on root: SCNNode) {
        if root.childNode(withName: "htSppBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSppBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPoplarBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSppDew(on root: SCNNode) {
        if root.childNode(withName: "htSppDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSppDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPoplarDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSppGrass(on root: SCNNode) {
        if root.childNode(withName: "htSppGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSppGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPoplarGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSppButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSppButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSppButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPoplarButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSppStone(on root: SCNNode) {
        if root.childNode(withName: "htSppStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSppStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPoplarStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSppSoil(on root: SCNNode) {
        if root.childNode(withName: "htSppSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSppSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPoplarSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSppCloth(on root: SCNNode) {
        if root.childNode(withName: "htSppCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSppCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPoplarCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSppBase(on root: SCNNode) {
        if root.childNode(withName: "htSppBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSppBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPoplarBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSppShadow(on root: SCNNode) {
        if root.childNode(withName: "htSppShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSppShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPoplarShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPoplarMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
