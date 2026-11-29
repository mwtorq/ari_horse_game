import SceneKit
import UIKit

/// Soft HT SoftFlagSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIWQBlooms(on: root)
        addIWQStems(on: root)
        addIWQLeaves(on: root)
        addIWQBees(on: root)
        addIWQDew(on: root)
        addIWQGrass(on: root)
        addIWQButterfly(on: root)
        addIWQStone(on: root)
        addIWQSoil(on: root)
        addIWQCloth(on: root)
        addIWQBase(on: root)
        addIWQShadow(on: root)
        polishSoftFlagSprayMossCrestMaterials(on: root)
    }

    private static func addIWQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIWQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWQStems(on root: SCNNode) {
        if root.childNode(withName: "htIWQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIWQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIWQBees(on root: SCNNode) {
        if root.childNode(withName: "htIWQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWQDew(on root: SCNNode) {
        if root.childNode(withName: "htIWQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIWQGrass(on root: SCNNode) {
        if root.childNode(withName: "htIWQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIWQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIWQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWQStone(on root: SCNNode) {
        if root.childNode(withName: "htIWQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWQSoil(on root: SCNNode) {
        if root.childNode(withName: "htIWQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlagSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWQCloth(on root: SCNNode) {
        if root.childNode(withName: "htIWQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlagSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWQBase(on root: SCNNode) {
        if root.childNode(withName: "htIWQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlagSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWQShadow(on root: SCNNode) {
        if root.childNode(withName: "htIWQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlagSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
