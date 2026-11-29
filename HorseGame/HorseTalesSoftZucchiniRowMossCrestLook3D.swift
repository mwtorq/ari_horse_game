import SceneKit
import UIKit

/// Soft HT SoftZucchiniRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftZucchiniRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAJLBlooms(on: root)
        addAJLStems(on: root)
        addAJLLeaves(on: root)
        addAJLBees(on: root)
        addAJLDew(on: root)
        addAJLGrass(on: root)
        addAJLButterfly(on: root)
        addAJLStone(on: root)
        addAJLSoil(on: root)
        addAJLCloth(on: root)
        addAJLBase(on: root)
        addAJLShadow(on: root)
        polishSoftZucchiniRowMossCrestMaterials(on: root)
    }

    private static func addAJLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAJLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJLBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softZucchiniRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJLStems(on root: SCNNode) {
        if root.childNode(withName: "htAJLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJLStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softZucchiniRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAJLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJLLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softZucchiniRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAJLBees(on root: SCNNode) {
        if root.childNode(withName: "htAJLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJLBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softZucchiniRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJLDew(on root: SCNNode) {
        if root.childNode(withName: "htAJLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJLDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softZucchiniRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAJLGrass(on root: SCNNode) {
        if root.childNode(withName: "htAJLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJLGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softZucchiniRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAJLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAJLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJLButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softZucchiniRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJLStone(on root: SCNNode) {
        if root.childNode(withName: "htAJLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJLStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softZucchiniRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJLSoil(on root: SCNNode) {
        if root.childNode(withName: "htAJLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJLSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softZucchiniRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJLCloth(on root: SCNNode) {
        if root.childNode(withName: "htAJLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJLCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softZucchiniRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJLBase(on root: SCNNode) {
        if root.childNode(withName: "htAJLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJLBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softZucchiniRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJLShadow(on root: SCNNode) {
        if root.childNode(withName: "htAJLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJLShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softZucchiniRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftZucchiniRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
