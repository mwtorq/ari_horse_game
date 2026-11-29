import SceneKit
import UIKit

/// Soft HT SoftBuckRubMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckRubMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYiqBlooms(on: root)
        addYiqStems(on: root)
        addYiqLeaves(on: root)
        addYiqBees(on: root)
        addYiqDew(on: root)
        addYiqGrass(on: root)
        addYiqButterfly(on: root)
        addYiqStone(on: root)
        addYiqSoil(on: root)
        addYiqCloth(on: root)
        addYiqBase(on: root)
        addYiqShadow(on: root)
        polishSoftBuckRubMossCrestMaterials(on: root)
    }

    private static func addYiqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYiqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiqBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckRubMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYiqStems(on root: SCNNode) {
        if root.childNode(withName: "htYiqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiqStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckRubMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYiqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYiqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiqLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckRubMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYiqBees(on root: SCNNode) {
        if root.childNode(withName: "htYiqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiqBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckRubMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYiqDew(on root: SCNNode) {
        if root.childNode(withName: "htYiqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiqDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckRubMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYiqGrass(on root: SCNNode) {
        if root.childNode(withName: "htYiqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiqGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckRubMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYiqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYiqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiqButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckRubMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYiqStone(on root: SCNNode) {
        if root.childNode(withName: "htYiqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiqStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckRubMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYiqSoil(on root: SCNNode) {
        if root.childNode(withName: "htYiqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiqSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBuckRubMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYiqCloth(on root: SCNNode) {
        if root.childNode(withName: "htYiqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiqCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBuckRubMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYiqBase(on root: SCNNode) {
        if root.childNode(withName: "htYiqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiqBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBuckRubMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYiqShadow(on root: SCNNode) {
        if root.childNode(withName: "htYiqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiqShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBuckRubMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckRubMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
