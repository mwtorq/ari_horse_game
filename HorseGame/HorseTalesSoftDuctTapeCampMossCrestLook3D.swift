import SceneKit
import UIKit

/// Soft HT SoftDuctTapeCampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDuctTapeCampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFWIBlooms(on: root)
        addFWIStems(on: root)
        addFWILeaves(on: root)
        addFWIBees(on: root)
        addFWIDew(on: root)
        addFWIGrass(on: root)
        addFWIButterfly(on: root)
        addFWIStone(on: root)
        addFWISoil(on: root)
        addFWICloth(on: root)
        addFWIBase(on: root)
        addFWIShadow(on: root)
        polishSoftDuctTapeCampMossCrestMaterials(on: root)
    }

    private static func addFWIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFWIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDuctTapeCampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWIStems(on root: SCNNode) {
        if root.childNode(withName: "htFWIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDuctTapeCampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWILeaves(on root: SCNNode) {
        if root.childNode(withName: "htFWILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDuctTapeCampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFWIBees(on root: SCNNode) {
        if root.childNode(withName: "htFWIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDuctTapeCampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWIDew(on root: SCNNode) {
        if root.childNode(withName: "htFWIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDuctTapeCampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFWIGrass(on root: SCNNode) {
        if root.childNode(withName: "htFWIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDuctTapeCampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFWIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFWIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDuctTapeCampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWIStone(on root: SCNNode) {
        if root.childNode(withName: "htFWIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDuctTapeCampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWISoil(on root: SCNNode) {
        if root.childNode(withName: "htFWISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDuctTapeCampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWICloth(on root: SCNNode) {
        if root.childNode(withName: "htFWICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDuctTapeCampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWIBase(on root: SCNNode) {
        if root.childNode(withName: "htFWIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDuctTapeCampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWIShadow(on root: SCNNode) {
        if root.childNode(withName: "htFWIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDuctTapeCampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDuctTapeCampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
