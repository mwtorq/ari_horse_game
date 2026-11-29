import SceneKit
import UIKit

/// Soft HT SoftWireSpoolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWireSpoolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEIUBlooms(on: root)
        addEIUStems(on: root)
        addEIULeaves(on: root)
        addEIUBees(on: root)
        addEIUDew(on: root)
        addEIUGrass(on: root)
        addEIUButterfly(on: root)
        addEIUStone(on: root)
        addEIUSoil(on: root)
        addEIUCloth(on: root)
        addEIUBase(on: root)
        addEIUShadow(on: root)
        polishSoftWireSpoolMossCrestMaterials(on: root)
    }

    private static func addEIUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEIUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWireSpoolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIUStems(on root: SCNNode) {
        if root.childNode(withName: "htEIUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWireSpoolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIULeaves(on root: SCNNode) {
        if root.childNode(withName: "htEIULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWireSpoolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEIUBees(on root: SCNNode) {
        if root.childNode(withName: "htEIUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWireSpoolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIUDew(on root: SCNNode) {
        if root.childNode(withName: "htEIUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWireSpoolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEIUGrass(on root: SCNNode) {
        if root.childNode(withName: "htEIUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWireSpoolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEIUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEIUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWireSpoolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIUStone(on root: SCNNode) {
        if root.childNode(withName: "htEIUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWireSpoolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIUSoil(on root: SCNNode) {
        if root.childNode(withName: "htEIUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWireSpoolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIUCloth(on root: SCNNode) {
        if root.childNode(withName: "htEIUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWireSpoolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIUBase(on root: SCNNode) {
        if root.childNode(withName: "htEIUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWireSpoolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIUShadow(on root: SCNNode) {
        if root.childNode(withName: "htEIUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWireSpoolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWireSpoolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
