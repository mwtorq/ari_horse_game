import SceneKit
import UIKit

/// Soft HT SoftCherryBombCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCherryBombCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFmmBlooms(on: root)
        addFmmStems(on: root)
        addFmmLeaves(on: root)
        addFmmBees(on: root)
        addFmmDew(on: root)
        addFmmGrass(on: root)
        addFmmButterfly(on: root)
        addFmmStone(on: root)
        addFmmSoil(on: root)
        addFmmCloth(on: root)
        addFmmBase(on: root)
        addFmmShadow(on: root)
        polishSoftCherryBombCrestMaterials(on: root)
    }

    private static func addFmmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFmmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmmBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCherryBombCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFmmStems(on root: SCNNode) {
        if root.childNode(withName: "htFmmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmmStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCherryBombCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFmmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFmmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmmLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCherryBombCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFmmBees(on root: SCNNode) {
        if root.childNode(withName: "htFmmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmmBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCherryBombCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFmmDew(on root: SCNNode) {
        if root.childNode(withName: "htFmmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmmDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCherryBombCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFmmGrass(on root: SCNNode) {
        if root.childNode(withName: "htFmmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmmGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCherryBombCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFmmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFmmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmmButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCherryBombCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFmmStone(on root: SCNNode) {
        if root.childNode(withName: "htFmmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmmStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCherryBombCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFmmSoil(on root: SCNNode) {
        if root.childNode(withName: "htFmmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmmSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCherryBombCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFmmCloth(on root: SCNNode) {
        if root.childNode(withName: "htFmmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmmCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCherryBombCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFmmBase(on root: SCNNode) {
        if root.childNode(withName: "htFmmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmmBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCherryBombCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFmmShadow(on root: SCNNode) {
        if root.childNode(withName: "htFmmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmmShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCherryBombCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCherryBombCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
