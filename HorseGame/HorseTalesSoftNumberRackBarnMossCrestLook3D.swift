import SceneKit
import UIKit

/// Soft HT SoftNumberRackBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberRackBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIMMBlooms(on: root)
        addIMMStems(on: root)
        addIMMLeaves(on: root)
        addIMMBees(on: root)
        addIMMDew(on: root)
        addIMMGrass(on: root)
        addIMMButterfly(on: root)
        addIMMStone(on: root)
        addIMMSoil(on: root)
        addIMMCloth(on: root)
        addIMMBase(on: root)
        addIMMShadow(on: root)
        polishSoftNumberRackBarnMossCrestMaterials(on: root)
    }

    private static func addIMMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIMMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberRackBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMMStems(on root: SCNNode) {
        if root.childNode(withName: "htIMMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberRackBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIMMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberRackBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIMMBees(on root: SCNNode) {
        if root.childNode(withName: "htIMMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberRackBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMMDew(on root: SCNNode) {
        if root.childNode(withName: "htIMMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberRackBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIMMGrass(on root: SCNNode) {
        if root.childNode(withName: "htIMMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberRackBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIMMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIMMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberRackBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMMStone(on root: SCNNode) {
        if root.childNode(withName: "htIMMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberRackBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMMSoil(on root: SCNNode) {
        if root.childNode(withName: "htIMMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNumberRackBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMMCloth(on root: SCNNode) {
        if root.childNode(withName: "htIMMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNumberRackBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMMBase(on root: SCNNode) {
        if root.childNode(withName: "htIMMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNumberRackBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMMShadow(on root: SCNNode) {
        if root.childNode(withName: "htIMMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNumberRackBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberRackBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
