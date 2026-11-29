import SceneKit
import UIKit

/// Soft HT SoftArcyriaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArcyriaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCiwBlooms(on: root)
        addCiwStems(on: root)
        addCiwLeaves(on: root)
        addCiwBees(on: root)
        addCiwDew(on: root)
        addCiwGrass(on: root)
        addCiwButterfly(on: root)
        addCiwStone(on: root)
        addCiwSoil(on: root)
        addCiwCloth(on: root)
        addCiwBase(on: root)
        addCiwShadow(on: root)
        polishSoftArcyriaCrestMaterials(on: root)
    }

    private static func addCiwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCiwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiwBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softArcyriaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCiwStems(on root: SCNNode) {
        if root.childNode(withName: "htCiwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiwStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softArcyriaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCiwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCiwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiwLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softArcyriaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCiwBees(on root: SCNNode) {
        if root.childNode(withName: "htCiwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiwBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softArcyriaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCiwDew(on root: SCNNode) {
        if root.childNode(withName: "htCiwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiwDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softArcyriaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCiwGrass(on root: SCNNode) {
        if root.childNode(withName: "htCiwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiwGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softArcyriaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCiwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCiwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiwButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softArcyriaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCiwStone(on root: SCNNode) {
        if root.childNode(withName: "htCiwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiwStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softArcyriaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCiwSoil(on root: SCNNode) {
        if root.childNode(withName: "htCiwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiwSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArcyriaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCiwCloth(on root: SCNNode) {
        if root.childNode(withName: "htCiwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiwCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArcyriaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCiwBase(on root: SCNNode) {
        if root.childNode(withName: "htCiwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiwBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArcyriaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCiwShadow(on root: SCNNode) {
        if root.childNode(withName: "htCiwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiwShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArcyriaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArcyriaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
