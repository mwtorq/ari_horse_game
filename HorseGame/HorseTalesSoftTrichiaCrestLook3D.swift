import SceneKit
import UIKit

/// Soft HT SoftTrichiaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrichiaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDiwBlooms(on: root)
        addDiwStems(on: root)
        addDiwLeaves(on: root)
        addDiwBees(on: root)
        addDiwDew(on: root)
        addDiwGrass(on: root)
        addDiwButterfly(on: root)
        addDiwStone(on: root)
        addDiwSoil(on: root)
        addDiwCloth(on: root)
        addDiwBase(on: root)
        addDiwShadow(on: root)
        polishSoftTrichiaCrestMaterials(on: root)
    }

    private static func addDiwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDiwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiwBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrichiaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDiwStems(on root: SCNNode) {
        if root.childNode(withName: "htDiwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiwStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrichiaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDiwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDiwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiwLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrichiaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDiwBees(on root: SCNNode) {
        if root.childNode(withName: "htDiwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiwBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrichiaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDiwDew(on root: SCNNode) {
        if root.childNode(withName: "htDiwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiwDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrichiaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDiwGrass(on root: SCNNode) {
        if root.childNode(withName: "htDiwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiwGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrichiaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDiwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDiwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiwButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrichiaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDiwStone(on root: SCNNode) {
        if root.childNode(withName: "htDiwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiwStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrichiaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDiwSoil(on root: SCNNode) {
        if root.childNode(withName: "htDiwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiwSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrichiaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDiwCloth(on root: SCNNode) {
        if root.childNode(withName: "htDiwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiwCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrichiaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDiwBase(on root: SCNNode) {
        if root.childNode(withName: "htDiwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiwBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrichiaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDiwShadow(on root: SCNNode) {
        if root.childNode(withName: "htDiwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiwShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrichiaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrichiaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
