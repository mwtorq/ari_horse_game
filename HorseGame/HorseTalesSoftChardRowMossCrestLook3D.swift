import SceneKit
import UIKit

/// Soft HT SoftChardRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChardRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAIDBlooms(on: root)
        addAIDStems(on: root)
        addAIDLeaves(on: root)
        addAIDBees(on: root)
        addAIDDew(on: root)
        addAIDGrass(on: root)
        addAIDButterfly(on: root)
        addAIDStone(on: root)
        addAIDSoil(on: root)
        addAIDCloth(on: root)
        addAIDBase(on: root)
        addAIDShadow(on: root)
        polishSoftChardRowMossCrestMaterials(on: root)
    }

    private static func addAIDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAIDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChardRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIDStems(on root: SCNNode) {
        if root.childNode(withName: "htAIDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChardRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAIDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChardRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAIDBees(on root: SCNNode) {
        if root.childNode(withName: "htAIDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChardRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIDDew(on root: SCNNode) {
        if root.childNode(withName: "htAIDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChardRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAIDGrass(on root: SCNNode) {
        if root.childNode(withName: "htAIDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChardRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAIDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAIDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChardRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIDStone(on root: SCNNode) {
        if root.childNode(withName: "htAIDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChardRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIDSoil(on root: SCNNode) {
        if root.childNode(withName: "htAIDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChardRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIDCloth(on root: SCNNode) {
        if root.childNode(withName: "htAIDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChardRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIDBase(on root: SCNNode) {
        if root.childNode(withName: "htAIDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChardRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIDShadow(on root: SCNNode) {
        if root.childNode(withName: "htAIDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChardRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChardRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
