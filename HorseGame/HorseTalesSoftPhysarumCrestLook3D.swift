import SceneKit
import UIKit

/// Soft HT SoftPhysarumCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPhysarumCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJiwBlooms(on: root)
        addJiwStems(on: root)
        addJiwLeaves(on: root)
        addJiwBees(on: root)
        addJiwDew(on: root)
        addJiwGrass(on: root)
        addJiwButterfly(on: root)
        addJiwStone(on: root)
        addJiwSoil(on: root)
        addJiwCloth(on: root)
        addJiwBase(on: root)
        addJiwShadow(on: root)
        polishSoftPhysarumCrestMaterials(on: root)
    }

    private static func addJiwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJiwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiwBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPhysarumCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJiwStems(on root: SCNNode) {
        if root.childNode(withName: "htJiwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiwStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPhysarumCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJiwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJiwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiwLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPhysarumCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJiwBees(on root: SCNNode) {
        if root.childNode(withName: "htJiwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiwBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPhysarumCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJiwDew(on root: SCNNode) {
        if root.childNode(withName: "htJiwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiwDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPhysarumCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJiwGrass(on root: SCNNode) {
        if root.childNode(withName: "htJiwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiwGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPhysarumCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJiwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJiwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiwButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPhysarumCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJiwStone(on root: SCNNode) {
        if root.childNode(withName: "htJiwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiwStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPhysarumCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJiwSoil(on root: SCNNode) {
        if root.childNode(withName: "htJiwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiwSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPhysarumCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJiwCloth(on root: SCNNode) {
        if root.childNode(withName: "htJiwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiwCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPhysarumCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJiwBase(on root: SCNNode) {
        if root.childNode(withName: "htJiwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiwBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPhysarumCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJiwShadow(on root: SCNNode) {
        if root.childNode(withName: "htJiwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiwShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPhysarumCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPhysarumCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
