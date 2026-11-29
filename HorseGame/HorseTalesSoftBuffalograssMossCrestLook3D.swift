import SceneKit
import UIKit

/// Soft HT SoftBuffalograssMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuffalograssMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIbxBlooms(on: root)
        addIbxStems(on: root)
        addIbxLeaves(on: root)
        addIbxBees(on: root)
        addIbxDew(on: root)
        addIbxGrass(on: root)
        addIbxButterfly(on: root)
        addIbxStone(on: root)
        addIbxSoil(on: root)
        addIbxCloth(on: root)
        addIbxBase(on: root)
        addIbxShadow(on: root)
        polishSoftBuffalograssMossCrestMaterials(on: root)
    }

    private static func addIbxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIbxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbxBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuffalograssMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIbxStems(on root: SCNNode) {
        if root.childNode(withName: "htIbxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbxStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuffalograssMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIbxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIbxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbxLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuffalograssMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIbxBees(on root: SCNNode) {
        if root.childNode(withName: "htIbxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbxBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuffalograssMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIbxDew(on root: SCNNode) {
        if root.childNode(withName: "htIbxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbxDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuffalograssMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIbxGrass(on root: SCNNode) {
        if root.childNode(withName: "htIbxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbxGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuffalograssMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIbxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIbxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbxButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuffalograssMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIbxStone(on root: SCNNode) {
        if root.childNode(withName: "htIbxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbxStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuffalograssMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIbxSoil(on root: SCNNode) {
        if root.childNode(withName: "htIbxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbxSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBuffalograssMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIbxCloth(on root: SCNNode) {
        if root.childNode(withName: "htIbxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbxCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBuffalograssMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIbxBase(on root: SCNNode) {
        if root.childNode(withName: "htIbxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbxBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBuffalograssMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIbxShadow(on root: SCNNode) {
        if root.childNode(withName: "htIbxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbxShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBuffalograssMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuffalograssMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
