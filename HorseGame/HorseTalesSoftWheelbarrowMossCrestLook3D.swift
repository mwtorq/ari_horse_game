import SceneKit
import UIKit

/// Soft HT SoftWheelbarrowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWheelbarrowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEwiBlooms(on: root)
        addEwiStems(on: root)
        addEwiLeaves(on: root)
        addEwiBees(on: root)
        addEwiDew(on: root)
        addEwiGrass(on: root)
        addEwiButterfly(on: root)
        addEwiStone(on: root)
        addEwiSoil(on: root)
        addEwiCloth(on: root)
        addEwiBase(on: root)
        addEwiShadow(on: root)
        polishSoftWheelbarrowMossCrestMaterials(on: root)
    }

    private static func addEwiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEwiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwiBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWheelbarrowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEwiStems(on root: SCNNode) {
        if root.childNode(withName: "htEwiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwiStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWheelbarrowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEwiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEwiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwiLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWheelbarrowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEwiBees(on root: SCNNode) {
        if root.childNode(withName: "htEwiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwiBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWheelbarrowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEwiDew(on root: SCNNode) {
        if root.childNode(withName: "htEwiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwiDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWheelbarrowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEwiGrass(on root: SCNNode) {
        if root.childNode(withName: "htEwiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwiGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWheelbarrowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEwiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEwiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwiButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWheelbarrowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEwiStone(on root: SCNNode) {
        if root.childNode(withName: "htEwiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwiStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWheelbarrowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEwiSoil(on root: SCNNode) {
        if root.childNode(withName: "htEwiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwiSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWheelbarrowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEwiCloth(on root: SCNNode) {
        if root.childNode(withName: "htEwiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwiCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWheelbarrowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEwiBase(on root: SCNNode) {
        if root.childNode(withName: "htEwiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwiBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWheelbarrowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEwiShadow(on root: SCNNode) {
        if root.childNode(withName: "htEwiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwiShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWheelbarrowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWheelbarrowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
