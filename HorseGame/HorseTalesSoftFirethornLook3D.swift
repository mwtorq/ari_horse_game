import SceneKit
import UIKit

/// Soft HT SoftFirethorn accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFirethornLook3D {

    static func applyAll(on root: SCNNode) {
        addSftBlooms(on: root)
        addSftStems(on: root)
        addSftLeaves(on: root)
        addSftBees(on: root)
        addSftDew(on: root)
        addSftGrass(on: root)
        addSftButterfly(on: root)
        addSftStone(on: root)
        addSftSoil(on: root)
        addSftCloth(on: root)
        addSftBase(on: root)
        addSftShadow(on: root)
        polishSoftFirethornMaterials(on: root)
    }

    private static func addSftBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSftBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSftBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softFirethornBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSftStems(on root: SCNNode) {
        if root.childNode(withName: "htSftStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSftStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softFirethornStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSftLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSftLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSftLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softFirethornLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSftBees(on root: SCNNode) {
        if root.childNode(withName: "htSftBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSftBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softFirethornBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSftDew(on root: SCNNode) {
        if root.childNode(withName: "htSftDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSftDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softFirethornDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSftGrass(on root: SCNNode) {
        if root.childNode(withName: "htSftGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSftGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softFirethornGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSftButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSftButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSftButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softFirethornButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSftStone(on root: SCNNode) {
        if root.childNode(withName: "htSftStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSftStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softFirethornStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSftSoil(on root: SCNNode) {
        if root.childNode(withName: "htSftSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSftSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFirethornSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSftCloth(on root: SCNNode) {
        if root.childNode(withName: "htSftCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSftCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFirethornCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSftBase(on root: SCNNode) {
        if root.childNode(withName: "htSftBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSftBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFirethornBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSftShadow(on root: SCNNode) {
        if root.childNode(withName: "htSftShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSftShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFirethornShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFirethornMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
