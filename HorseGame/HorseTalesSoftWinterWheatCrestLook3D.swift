import SceneKit
import UIKit

/// Soft HT SoftWinterWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWinterWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWiwBlooms(on: root)
        addWiwStems(on: root)
        addWiwLeaves(on: root)
        addWiwBees(on: root)
        addWiwDew(on: root)
        addWiwGrass(on: root)
        addWiwButterfly(on: root)
        addWiwStone(on: root)
        addWiwSoil(on: root)
        addWiwCloth(on: root)
        addWiwBase(on: root)
        addWiwShadow(on: root)
        polishSoftWinterWheatCrestMaterials(on: root)
    }

    private static func addWiwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWiwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiwBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWinterWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWiwStems(on root: SCNNode) {
        if root.childNode(withName: "htWiwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiwStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWinterWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWiwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWiwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiwLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWinterWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWiwBees(on root: SCNNode) {
        if root.childNode(withName: "htWiwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiwBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWinterWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWiwDew(on root: SCNNode) {
        if root.childNode(withName: "htWiwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiwDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWinterWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWiwGrass(on root: SCNNode) {
        if root.childNode(withName: "htWiwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiwGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWinterWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWiwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWiwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiwButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWinterWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWiwStone(on root: SCNNode) {
        if root.childNode(withName: "htWiwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiwStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWinterWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWiwSoil(on root: SCNNode) {
        if root.childNode(withName: "htWiwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiwSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWinterWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWiwCloth(on root: SCNNode) {
        if root.childNode(withName: "htWiwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiwCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWinterWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWiwBase(on root: SCNNode) {
        if root.childNode(withName: "htWiwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiwBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWinterWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWiwShadow(on root: SCNNode) {
        if root.childNode(withName: "htWiwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiwShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWinterWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWinterWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
