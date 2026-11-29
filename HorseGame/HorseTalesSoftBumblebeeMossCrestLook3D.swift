import SceneKit
import UIKit

/// Soft HT SoftBumblebeeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBumblebeeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYhwBlooms(on: root)
        addYhwStems(on: root)
        addYhwLeaves(on: root)
        addYhwBees(on: root)
        addYhwDew(on: root)
        addYhwGrass(on: root)
        addYhwButterfly(on: root)
        addYhwStone(on: root)
        addYhwSoil(on: root)
        addYhwCloth(on: root)
        addYhwBase(on: root)
        addYhwShadow(on: root)
        polishSoftBumblebeeMossCrestMaterials(on: root)
    }

    private static func addYhwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYhwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhwBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBumblebeeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYhwStems(on root: SCNNode) {
        if root.childNode(withName: "htYhwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhwStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBumblebeeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYhwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYhwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhwLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBumblebeeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYhwBees(on root: SCNNode) {
        if root.childNode(withName: "htYhwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhwBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBumblebeeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYhwDew(on root: SCNNode) {
        if root.childNode(withName: "htYhwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhwDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBumblebeeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYhwGrass(on root: SCNNode) {
        if root.childNode(withName: "htYhwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhwGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBumblebeeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYhwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYhwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhwButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBumblebeeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYhwStone(on root: SCNNode) {
        if root.childNode(withName: "htYhwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhwStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBumblebeeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYhwSoil(on root: SCNNode) {
        if root.childNode(withName: "htYhwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhwSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBumblebeeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYhwCloth(on root: SCNNode) {
        if root.childNode(withName: "htYhwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhwCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBumblebeeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYhwBase(on root: SCNNode) {
        if root.childNode(withName: "htYhwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhwBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBumblebeeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYhwShadow(on root: SCNNode) {
        if root.childNode(withName: "htYhwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhwShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBumblebeeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBumblebeeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
