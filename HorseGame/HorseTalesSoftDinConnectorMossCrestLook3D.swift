import SceneKit
import UIKit

/// Soft HT SoftDinConnectorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDinConnectorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEILBlooms(on: root)
        addEILStems(on: root)
        addEILLeaves(on: root)
        addEILBees(on: root)
        addEILDew(on: root)
        addEILGrass(on: root)
        addEILButterfly(on: root)
        addEILStone(on: root)
        addEILSoil(on: root)
        addEILCloth(on: root)
        addEILBase(on: root)
        addEILShadow(on: root)
        polishSoftDinConnectorMossCrestMaterials(on: root)
    }

    private static func addEILBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEILBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEILBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDinConnectorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEILStems(on root: SCNNode) {
        if root.childNode(withName: "htEILStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEILStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDinConnectorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEILLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEILLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEILLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDinConnectorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEILBees(on root: SCNNode) {
        if root.childNode(withName: "htEILBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEILBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDinConnectorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEILDew(on root: SCNNode) {
        if root.childNode(withName: "htEILDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEILDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDinConnectorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEILGrass(on root: SCNNode) {
        if root.childNode(withName: "htEILGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEILGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDinConnectorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEILButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEILButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEILButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDinConnectorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEILStone(on root: SCNNode) {
        if root.childNode(withName: "htEILStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEILStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDinConnectorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEILSoil(on root: SCNNode) {
        if root.childNode(withName: "htEILSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEILSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDinConnectorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEILCloth(on root: SCNNode) {
        if root.childNode(withName: "htEILCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEILCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDinConnectorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEILBase(on root: SCNNode) {
        if root.childNode(withName: "htEILBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEILBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDinConnectorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEILShadow(on root: SCNNode) {
        if root.childNode(withName: "htEILShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEILShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDinConnectorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDinConnectorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
