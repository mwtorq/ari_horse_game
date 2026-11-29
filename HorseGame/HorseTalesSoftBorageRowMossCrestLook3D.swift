import SceneKit
import UIKit

/// Soft HT SoftBorageRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBorageRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAINBlooms(on: root)
        addAINStems(on: root)
        addAINLeaves(on: root)
        addAINBees(on: root)
        addAINDew(on: root)
        addAINGrass(on: root)
        addAINButterfly(on: root)
        addAINStone(on: root)
        addAINSoil(on: root)
        addAINCloth(on: root)
        addAINBase(on: root)
        addAINShadow(on: root)
        polishSoftBorageRowMossCrestMaterials(on: root)
    }

    private static func addAINBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAINBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAINBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBorageRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAINStems(on root: SCNNode) {
        if root.childNode(withName: "htAINStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAINStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBorageRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAINLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAINLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAINLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBorageRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAINBees(on root: SCNNode) {
        if root.childNode(withName: "htAINBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAINBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBorageRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAINDew(on root: SCNNode) {
        if root.childNode(withName: "htAINDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAINDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBorageRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAINGrass(on root: SCNNode) {
        if root.childNode(withName: "htAINGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAINGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBorageRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAINButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAINButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAINButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBorageRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAINStone(on root: SCNNode) {
        if root.childNode(withName: "htAINStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAINStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBorageRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAINSoil(on root: SCNNode) {
        if root.childNode(withName: "htAINSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAINSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBorageRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAINCloth(on root: SCNNode) {
        if root.childNode(withName: "htAINCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAINCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBorageRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAINBase(on root: SCNNode) {
        if root.childNode(withName: "htAINBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAINBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBorageRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAINShadow(on root: SCNNode) {
        if root.childNode(withName: "htAINShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAINShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBorageRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBorageRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
