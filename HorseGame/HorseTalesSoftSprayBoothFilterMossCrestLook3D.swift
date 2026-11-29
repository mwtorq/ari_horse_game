import SceneKit
import UIKit

/// Soft HT SoftSprayBoothFilterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSprayBoothFilterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEOLBlooms(on: root)
        addEOLStems(on: root)
        addEOLLeaves(on: root)
        addEOLBees(on: root)
        addEOLDew(on: root)
        addEOLGrass(on: root)
        addEOLButterfly(on: root)
        addEOLStone(on: root)
        addEOLSoil(on: root)
        addEOLCloth(on: root)
        addEOLBase(on: root)
        addEOLShadow(on: root)
        polishSoftSprayBoothFilterMossCrestMaterials(on: root)
    }

    private static func addEOLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEOLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSprayBoothFilterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOLStems(on root: SCNNode) {
        if root.childNode(withName: "htEOLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSprayBoothFilterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEOLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSprayBoothFilterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEOLBees(on root: SCNNode) {
        if root.childNode(withName: "htEOLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSprayBoothFilterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOLDew(on root: SCNNode) {
        if root.childNode(withName: "htEOLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSprayBoothFilterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEOLGrass(on root: SCNNode) {
        if root.childNode(withName: "htEOLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSprayBoothFilterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEOLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEOLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSprayBoothFilterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOLStone(on root: SCNNode) {
        if root.childNode(withName: "htEOLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSprayBoothFilterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOLSoil(on root: SCNNode) {
        if root.childNode(withName: "htEOLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSprayBoothFilterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOLCloth(on root: SCNNode) {
        if root.childNode(withName: "htEOLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSprayBoothFilterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOLBase(on root: SCNNode) {
        if root.childNode(withName: "htEOLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSprayBoothFilterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOLShadow(on root: SCNNode) {
        if root.childNode(withName: "htEOLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSprayBoothFilterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSprayBoothFilterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
