import SceneKit
import UIKit

/// Soft HT SoftDidymiumCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDidymiumCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLiwBlooms(on: root)
        addLiwStems(on: root)
        addLiwLeaves(on: root)
        addLiwBees(on: root)
        addLiwDew(on: root)
        addLiwGrass(on: root)
        addLiwButterfly(on: root)
        addLiwStone(on: root)
        addLiwSoil(on: root)
        addLiwCloth(on: root)
        addLiwBase(on: root)
        addLiwShadow(on: root)
        polishSoftDidymiumCrestMaterials(on: root)
    }

    private static func addLiwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLiwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLiwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDidymiumCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLiwStems(on root: SCNNode) {
        if root.childNode(withName: "htLiwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLiwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDidymiumCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLiwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLiwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLiwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDidymiumCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLiwBees(on root: SCNNode) {
        if root.childNode(withName: "htLiwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLiwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDidymiumCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLiwDew(on root: SCNNode) {
        if root.childNode(withName: "htLiwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLiwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDidymiumCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLiwGrass(on root: SCNNode) {
        if root.childNode(withName: "htLiwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLiwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDidymiumCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLiwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLiwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLiwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDidymiumCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLiwStone(on root: SCNNode) {
        if root.childNode(withName: "htLiwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLiwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDidymiumCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLiwSoil(on root: SCNNode) {
        if root.childNode(withName: "htLiwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLiwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDidymiumCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLiwCloth(on root: SCNNode) {
        if root.childNode(withName: "htLiwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLiwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDidymiumCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLiwBase(on root: SCNNode) {
        if root.childNode(withName: "htLiwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLiwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDidymiumCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLiwShadow(on root: SCNNode) {
        if root.childNode(withName: "htLiwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLiwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDidymiumCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDidymiumCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
