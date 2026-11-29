import SceneKit
import UIKit

/// Soft HT SoftBackSupportMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBackSupportMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCXXBlooms(on: root)
        addCXXStems(on: root)
        addCXXLeaves(on: root)
        addCXXBees(on: root)
        addCXXDew(on: root)
        addCXXGrass(on: root)
        addCXXButterfly(on: root)
        addCXXStone(on: root)
        addCXXSoil(on: root)
        addCXXCloth(on: root)
        addCXXBase(on: root)
        addCXXShadow(on: root)
        polishSoftBackSupportMossCrestMaterials(on: root)
    }

    private static func addCXXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCXXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXXBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBackSupportMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXXStems(on root: SCNNode) {
        if root.childNode(withName: "htCXXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXXStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBackSupportMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCXXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXXLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBackSupportMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCXXBees(on root: SCNNode) {
        if root.childNode(withName: "htCXXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXXBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBackSupportMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXXDew(on root: SCNNode) {
        if root.childNode(withName: "htCXXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXXDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBackSupportMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCXXGrass(on root: SCNNode) {
        if root.childNode(withName: "htCXXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXXGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBackSupportMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCXXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCXXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXXButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBackSupportMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXXStone(on root: SCNNode) {
        if root.childNode(withName: "htCXXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXXStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBackSupportMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXXSoil(on root: SCNNode) {
        if root.childNode(withName: "htCXXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXXSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBackSupportMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXXCloth(on root: SCNNode) {
        if root.childNode(withName: "htCXXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXXCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBackSupportMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXXBase(on root: SCNNode) {
        if root.childNode(withName: "htCXXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXXBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBackSupportMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXXShadow(on root: SCNNode) {
        if root.childNode(withName: "htCXXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXXShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBackSupportMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBackSupportMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
