import SceneKit
import UIKit

/// Soft HT SoftHemitrichiaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHemitrichiaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEiwBlooms(on: root)
        addEiwStems(on: root)
        addEiwLeaves(on: root)
        addEiwBees(on: root)
        addEiwDew(on: root)
        addEiwGrass(on: root)
        addEiwButterfly(on: root)
        addEiwStone(on: root)
        addEiwSoil(on: root)
        addEiwCloth(on: root)
        addEiwBase(on: root)
        addEiwShadow(on: root)
        polishSoftHemitrichiaCrestMaterials(on: root)
    }

    private static func addEiwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEiwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHemitrichiaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEiwStems(on root: SCNNode) {
        if root.childNode(withName: "htEiwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHemitrichiaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEiwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEiwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHemitrichiaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEiwBees(on root: SCNNode) {
        if root.childNode(withName: "htEiwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHemitrichiaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEiwDew(on root: SCNNode) {
        if root.childNode(withName: "htEiwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHemitrichiaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEiwGrass(on root: SCNNode) {
        if root.childNode(withName: "htEiwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHemitrichiaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEiwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEiwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHemitrichiaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEiwStone(on root: SCNNode) {
        if root.childNode(withName: "htEiwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHemitrichiaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEiwSoil(on root: SCNNode) {
        if root.childNode(withName: "htEiwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHemitrichiaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEiwCloth(on root: SCNNode) {
        if root.childNode(withName: "htEiwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHemitrichiaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEiwBase(on root: SCNNode) {
        if root.childNode(withName: "htEiwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHemitrichiaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEiwShadow(on root: SCNNode) {
        if root.childNode(withName: "htEiwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHemitrichiaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHemitrichiaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
