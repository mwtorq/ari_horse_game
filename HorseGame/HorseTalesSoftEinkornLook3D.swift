import SceneKit
import UIKit

/// Soft HT SoftEinkorn accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEinkornLook3D {

    static func applyAll(on root: SCNNode) {
        addEinBlooms(on: root)
        addEinStems(on: root)
        addEinLeaves(on: root)
        addEinBees(on: root)
        addEinDew(on: root)
        addEinGrass(on: root)
        addEinButterfly(on: root)
        addEinStone(on: root)
        addEinSoil(on: root)
        addEinCloth(on: root)
        addEinBase(on: root)
        addEinShadow(on: root)
        polishSoftEinkornMaterials(on: root)
    }

    private static func addEinBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEinBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEinBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEinkornBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEinStems(on root: SCNNode) {
        if root.childNode(withName: "htEinStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEinStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEinkornStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEinLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEinLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEinLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEinkornLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEinBees(on root: SCNNode) {
        if root.childNode(withName: "htEinBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEinBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEinkornBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEinDew(on root: SCNNode) {
        if root.childNode(withName: "htEinDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEinDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEinkornDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEinGrass(on root: SCNNode) {
        if root.childNode(withName: "htEinGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEinGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEinkornGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEinButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEinButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEinButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEinkornButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEinStone(on root: SCNNode) {
        if root.childNode(withName: "htEinStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEinStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEinkornStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEinSoil(on root: SCNNode) {
        if root.childNode(withName: "htEinSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEinSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEinkornSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEinCloth(on root: SCNNode) {
        if root.childNode(withName: "htEinCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEinCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEinkornCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEinBase(on root: SCNNode) {
        if root.childNode(withName: "htEinBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEinBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEinkornBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEinShadow(on root: SCNNode) {
        if root.childNode(withName: "htEinShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEinShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEinkornShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEinkornMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
