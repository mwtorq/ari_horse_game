import SceneKit
import UIKit

/// Soft HT SoftHoofPickSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoofPickSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCEZBlooms(on: root)
        addCEZStems(on: root)
        addCEZLeaves(on: root)
        addCEZBees(on: root)
        addCEZDew(on: root)
        addCEZGrass(on: root)
        addCEZButterfly(on: root)
        addCEZStone(on: root)
        addCEZSoil(on: root)
        addCEZCloth(on: root)
        addCEZBase(on: root)
        addCEZShadow(on: root)
        polishSoftHoofPickSetMossCrestMaterials(on: root)
    }

    private static func addCEZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCEZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEZBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoofPickSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEZStems(on root: SCNNode) {
        if root.childNode(withName: "htCEZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEZStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoofPickSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCEZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEZLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoofPickSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCEZBees(on root: SCNNode) {
        if root.childNode(withName: "htCEZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEZBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoofPickSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEZDew(on root: SCNNode) {
        if root.childNode(withName: "htCEZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEZDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoofPickSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCEZGrass(on root: SCNNode) {
        if root.childNode(withName: "htCEZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEZGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoofPickSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCEZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCEZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEZButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoofPickSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEZStone(on root: SCNNode) {
        if root.childNode(withName: "htCEZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEZStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoofPickSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEZSoil(on root: SCNNode) {
        if root.childNode(withName: "htCEZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEZSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoofPickSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEZCloth(on root: SCNNode) {
        if root.childNode(withName: "htCEZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEZCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoofPickSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEZBase(on root: SCNNode) {
        if root.childNode(withName: "htCEZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEZBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoofPickSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEZShadow(on root: SCNNode) {
        if root.childNode(withName: "htCEZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEZShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoofPickSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoofPickSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
