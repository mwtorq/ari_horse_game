import SceneKit
import UIKit

/// Soft HT SoftPebbleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPebbleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPeeBlooms(on: root)
        addPeeStems(on: root)
        addPeeLeaves(on: root)
        addPeeBees(on: root)
        addPeeDew(on: root)
        addPeeGrass(on: root)
        addPeeButterfly(on: root)
        addPeeStone(on: root)
        addPeeSoil(on: root)
        addPeeCloth(on: root)
        addPeeBase(on: root)
        addPeeShadow(on: root)
        polishSoftPebbleMossCrestMaterials(on: root)
    }

    private static func addPeeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPeeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeeBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPebbleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPeeStems(on root: SCNNode) {
        if root.childNode(withName: "htPeeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeeStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPebbleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPeeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPeeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeeLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPebbleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPeeBees(on root: SCNNode) {
        if root.childNode(withName: "htPeeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeeBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPebbleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPeeDew(on root: SCNNode) {
        if root.childNode(withName: "htPeeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeeDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPebbleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPeeGrass(on root: SCNNode) {
        if root.childNode(withName: "htPeeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeeGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPebbleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPeeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPeeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeeButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPebbleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPeeStone(on root: SCNNode) {
        if root.childNode(withName: "htPeeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeeStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPebbleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPeeSoil(on root: SCNNode) {
        if root.childNode(withName: "htPeeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeeSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPebbleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPeeCloth(on root: SCNNode) {
        if root.childNode(withName: "htPeeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeeCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPebbleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPeeBase(on root: SCNNode) {
        if root.childNode(withName: "htPeeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeeBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPebbleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPeeShadow(on root: SCNNode) {
        if root.childNode(withName: "htPeeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeeShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPebbleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPebbleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
