import SceneKit
import UIKit

/// Soft HT SoftSwitchPlateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSwitchPlateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEASBlooms(on: root)
        addEASStems(on: root)
        addEASLeaves(on: root)
        addEASBees(on: root)
        addEASDew(on: root)
        addEASGrass(on: root)
        addEASButterfly(on: root)
        addEASStone(on: root)
        addEASSoil(on: root)
        addEASCloth(on: root)
        addEASBase(on: root)
        addEASShadow(on: root)
        polishSoftSwitchPlateMossCrestMaterials(on: root)
    }

    private static func addEASBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEASBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEASBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSwitchPlateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEASStems(on root: SCNNode) {
        if root.childNode(withName: "htEASStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEASStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSwitchPlateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEASLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEASLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEASLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSwitchPlateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEASBees(on root: SCNNode) {
        if root.childNode(withName: "htEASBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEASBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSwitchPlateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEASDew(on root: SCNNode) {
        if root.childNode(withName: "htEASDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEASDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSwitchPlateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEASGrass(on root: SCNNode) {
        if root.childNode(withName: "htEASGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEASGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSwitchPlateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEASButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEASButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEASButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSwitchPlateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEASStone(on root: SCNNode) {
        if root.childNode(withName: "htEASStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEASStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSwitchPlateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEASSoil(on root: SCNNode) {
        if root.childNode(withName: "htEASSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEASSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSwitchPlateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEASCloth(on root: SCNNode) {
        if root.childNode(withName: "htEASCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEASCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSwitchPlateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEASBase(on root: SCNNode) {
        if root.childNode(withName: "htEASBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEASBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSwitchPlateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEASShadow(on root: SCNNode) {
        if root.childNode(withName: "htEASShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEASShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSwitchPlateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSwitchPlateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
