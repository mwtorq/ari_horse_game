import SceneKit
import UIKit

/// Soft HT SoftWoolSockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoolSockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOifBlooms(on: root)
        addOifStems(on: root)
        addOifLeaves(on: root)
        addOifBees(on: root)
        addOifDew(on: root)
        addOifGrass(on: root)
        addOifButterfly(on: root)
        addOifStone(on: root)
        addOifSoil(on: root)
        addOifCloth(on: root)
        addOifBase(on: root)
        addOifShadow(on: root)
        polishSoftWoolSockMossCrestMaterials(on: root)
    }

    private static func addOifBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOifBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOifBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoolSockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOifStems(on root: SCNNode) {
        if root.childNode(withName: "htOifStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOifStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoolSockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOifLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOifLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOifLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoolSockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOifBees(on root: SCNNode) {
        if root.childNode(withName: "htOifBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOifBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoolSockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOifDew(on root: SCNNode) {
        if root.childNode(withName: "htOifDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOifDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoolSockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOifGrass(on root: SCNNode) {
        if root.childNode(withName: "htOifGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOifGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoolSockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOifButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOifButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOifButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoolSockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOifStone(on root: SCNNode) {
        if root.childNode(withName: "htOifStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOifStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoolSockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOifSoil(on root: SCNNode) {
        if root.childNode(withName: "htOifSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOifSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWoolSockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOifCloth(on root: SCNNode) {
        if root.childNode(withName: "htOifCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOifCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWoolSockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOifBase(on root: SCNNode) {
        if root.childNode(withName: "htOifBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOifBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWoolSockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOifShadow(on root: SCNNode) {
        if root.childNode(withName: "htOifShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOifShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWoolSockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoolSockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
