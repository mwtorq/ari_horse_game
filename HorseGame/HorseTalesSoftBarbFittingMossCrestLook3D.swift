import SceneKit
import UIKit

/// Soft HT SoftBarbFittingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarbFittingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCRZBlooms(on: root)
        addCRZStems(on: root)
        addCRZLeaves(on: root)
        addCRZBees(on: root)
        addCRZDew(on: root)
        addCRZGrass(on: root)
        addCRZButterfly(on: root)
        addCRZStone(on: root)
        addCRZSoil(on: root)
        addCRZCloth(on: root)
        addCRZBase(on: root)
        addCRZShadow(on: root)
        polishSoftBarbFittingMossCrestMaterials(on: root)
    }

    private static func addCRZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCRZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarbFittingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRZStems(on root: SCNNode) {
        if root.childNode(withName: "htCRZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarbFittingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCRZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarbFittingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCRZBees(on root: SCNNode) {
        if root.childNode(withName: "htCRZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarbFittingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRZDew(on root: SCNNode) {
        if root.childNode(withName: "htCRZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarbFittingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCRZGrass(on root: SCNNode) {
        if root.childNode(withName: "htCRZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarbFittingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCRZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCRZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarbFittingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRZStone(on root: SCNNode) {
        if root.childNode(withName: "htCRZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarbFittingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRZSoil(on root: SCNNode) {
        if root.childNode(withName: "htCRZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarbFittingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRZCloth(on root: SCNNode) {
        if root.childNode(withName: "htCRZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarbFittingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRZBase(on root: SCNNode) {
        if root.childNode(withName: "htCRZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarbFittingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRZShadow(on root: SCNNode) {
        if root.childNode(withName: "htCRZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarbFittingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarbFittingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
