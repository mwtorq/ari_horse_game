import SceneKit
import UIKit

/// Soft HT SoftLycogalaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLycogalaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNiwBlooms(on: root)
        addNiwStems(on: root)
        addNiwLeaves(on: root)
        addNiwBees(on: root)
        addNiwDew(on: root)
        addNiwGrass(on: root)
        addNiwButterfly(on: root)
        addNiwStone(on: root)
        addNiwSoil(on: root)
        addNiwCloth(on: root)
        addNiwBase(on: root)
        addNiwShadow(on: root)
        polishSoftLycogalaCrestMaterials(on: root)
    }

    private static func addNiwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNiwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNiwBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLycogalaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNiwStems(on root: SCNNode) {
        if root.childNode(withName: "htNiwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNiwStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLycogalaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNiwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNiwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNiwLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLycogalaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNiwBees(on root: SCNNode) {
        if root.childNode(withName: "htNiwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNiwBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLycogalaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNiwDew(on root: SCNNode) {
        if root.childNode(withName: "htNiwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNiwDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLycogalaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNiwGrass(on root: SCNNode) {
        if root.childNode(withName: "htNiwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNiwGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLycogalaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNiwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNiwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNiwButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLycogalaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNiwStone(on root: SCNNode) {
        if root.childNode(withName: "htNiwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNiwStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLycogalaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNiwSoil(on root: SCNNode) {
        if root.childNode(withName: "htNiwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNiwSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLycogalaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNiwCloth(on root: SCNNode) {
        if root.childNode(withName: "htNiwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNiwCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLycogalaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNiwBase(on root: SCNNode) {
        if root.childNode(withName: "htNiwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNiwBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLycogalaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNiwShadow(on root: SCNNode) {
        if root.childNode(withName: "htNiwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNiwShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLycogalaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLycogalaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
