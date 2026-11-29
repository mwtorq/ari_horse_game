import SceneKit
import UIKit

/// Soft HT SoftWaterFilterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterFilterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIbmBlooms(on: root)
        addIbmStems(on: root)
        addIbmLeaves(on: root)
        addIbmBees(on: root)
        addIbmDew(on: root)
        addIbmGrass(on: root)
        addIbmButterfly(on: root)
        addIbmStone(on: root)
        addIbmSoil(on: root)
        addIbmCloth(on: root)
        addIbmBase(on: root)
        addIbmShadow(on: root)
        polishSoftWaterFilterMossCrestMaterials(on: root)
    }

    private static func addIbmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIbmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbmBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterFilterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIbmStems(on root: SCNNode) {
        if root.childNode(withName: "htIbmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbmStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterFilterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIbmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIbmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbmLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterFilterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIbmBees(on root: SCNNode) {
        if root.childNode(withName: "htIbmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbmBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterFilterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIbmDew(on root: SCNNode) {
        if root.childNode(withName: "htIbmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbmDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterFilterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIbmGrass(on root: SCNNode) {
        if root.childNode(withName: "htIbmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbmGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterFilterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIbmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIbmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbmButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterFilterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIbmStone(on root: SCNNode) {
        if root.childNode(withName: "htIbmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbmStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterFilterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIbmSoil(on root: SCNNode) {
        if root.childNode(withName: "htIbmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbmSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWaterFilterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIbmCloth(on root: SCNNode) {
        if root.childNode(withName: "htIbmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbmCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWaterFilterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIbmBase(on root: SCNNode) {
        if root.childNode(withName: "htIbmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbmBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWaterFilterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIbmShadow(on root: SCNNode) {
        if root.childNode(withName: "htIbmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbmShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWaterFilterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterFilterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
