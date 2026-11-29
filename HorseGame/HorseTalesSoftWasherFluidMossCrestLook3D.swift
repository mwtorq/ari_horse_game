import SceneKit
import UIKit

/// Soft HT SoftWasherFluidMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWasherFluidMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEDUBlooms(on: root)
        addEDUStems(on: root)
        addEDULeaves(on: root)
        addEDUBees(on: root)
        addEDUDew(on: root)
        addEDUGrass(on: root)
        addEDUButterfly(on: root)
        addEDUStone(on: root)
        addEDUSoil(on: root)
        addEDUCloth(on: root)
        addEDUBase(on: root)
        addEDUShadow(on: root)
        polishSoftWasherFluidMossCrestMaterials(on: root)
    }

    private static func addEDUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEDUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWasherFluidMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDUStems(on root: SCNNode) {
        if root.childNode(withName: "htEDUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWasherFluidMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDULeaves(on root: SCNNode) {
        if root.childNode(withName: "htEDULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWasherFluidMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEDUBees(on root: SCNNode) {
        if root.childNode(withName: "htEDUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWasherFluidMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDUDew(on root: SCNNode) {
        if root.childNode(withName: "htEDUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWasherFluidMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEDUGrass(on root: SCNNode) {
        if root.childNode(withName: "htEDUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWasherFluidMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEDUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEDUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWasherFluidMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDUStone(on root: SCNNode) {
        if root.childNode(withName: "htEDUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWasherFluidMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDUSoil(on root: SCNNode) {
        if root.childNode(withName: "htEDUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWasherFluidMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDUCloth(on root: SCNNode) {
        if root.childNode(withName: "htEDUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWasherFluidMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDUBase(on root: SCNNode) {
        if root.childNode(withName: "htEDUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWasherFluidMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDUShadow(on root: SCNNode) {
        if root.childNode(withName: "htEDUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWasherFluidMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWasherFluidMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
