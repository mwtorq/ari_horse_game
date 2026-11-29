import SceneKit
import UIKit

/// Soft HT SoftQuickCouplerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuickCouplerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCRXBlooms(on: root)
        addCRXStems(on: root)
        addCRXLeaves(on: root)
        addCRXBees(on: root)
        addCRXDew(on: root)
        addCRXGrass(on: root)
        addCRXButterfly(on: root)
        addCRXStone(on: root)
        addCRXSoil(on: root)
        addCRXCloth(on: root)
        addCRXBase(on: root)
        addCRXShadow(on: root)
        polishSoftQuickCouplerMossCrestMaterials(on: root)
    }

    private static func addCRXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCRXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRXBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuickCouplerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRXStems(on root: SCNNode) {
        if root.childNode(withName: "htCRXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRXStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuickCouplerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCRXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRXLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuickCouplerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCRXBees(on root: SCNNode) {
        if root.childNode(withName: "htCRXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRXBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuickCouplerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRXDew(on root: SCNNode) {
        if root.childNode(withName: "htCRXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRXDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuickCouplerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCRXGrass(on root: SCNNode) {
        if root.childNode(withName: "htCRXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRXGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuickCouplerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCRXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCRXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRXButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuickCouplerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRXStone(on root: SCNNode) {
        if root.childNode(withName: "htCRXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRXStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuickCouplerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRXSoil(on root: SCNNode) {
        if root.childNode(withName: "htCRXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRXSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softQuickCouplerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRXCloth(on root: SCNNode) {
        if root.childNode(withName: "htCRXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRXCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softQuickCouplerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRXBase(on root: SCNNode) {
        if root.childNode(withName: "htCRXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRXBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softQuickCouplerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRXShadow(on root: SCNNode) {
        if root.childNode(withName: "htCRXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRXShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softQuickCouplerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuickCouplerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
