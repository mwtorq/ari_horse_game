import SceneKit
import UIKit

/// Soft HT SoftInterruptedFernCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInterruptedFernCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJxaBlooms(on: root)
        addJxaStems(on: root)
        addJxaLeaves(on: root)
        addJxaBees(on: root)
        addJxaDew(on: root)
        addJxaGrass(on: root)
        addJxaButterfly(on: root)
        addJxaStone(on: root)
        addJxaSoil(on: root)
        addJxaCloth(on: root)
        addJxaBase(on: root)
        addJxaShadow(on: root)
        polishSoftInterruptedFernCrestMaterials(on: root)
    }

    private static func addJxaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJxaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJxaBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softInterruptedFernCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJxaStems(on root: SCNNode) {
        if root.childNode(withName: "htJxaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJxaStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softInterruptedFernCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJxaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJxaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJxaLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softInterruptedFernCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJxaBees(on root: SCNNode) {
        if root.childNode(withName: "htJxaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJxaBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softInterruptedFernCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJxaDew(on root: SCNNode) {
        if root.childNode(withName: "htJxaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJxaDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softInterruptedFernCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJxaGrass(on root: SCNNode) {
        if root.childNode(withName: "htJxaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJxaGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softInterruptedFernCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJxaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJxaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJxaButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softInterruptedFernCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJxaStone(on root: SCNNode) {
        if root.childNode(withName: "htJxaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJxaStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softInterruptedFernCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJxaSoil(on root: SCNNode) {
        if root.childNode(withName: "htJxaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJxaSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softInterruptedFernCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJxaCloth(on root: SCNNode) {
        if root.childNode(withName: "htJxaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJxaCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softInterruptedFernCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJxaBase(on root: SCNNode) {
        if root.childNode(withName: "htJxaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJxaBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softInterruptedFernCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJxaShadow(on root: SCNNode) {
        if root.childNode(withName: "htJxaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJxaShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softInterruptedFernCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInterruptedFernCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
