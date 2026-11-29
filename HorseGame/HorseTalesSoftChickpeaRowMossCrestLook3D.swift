import SceneKit
import UIKit

/// Soft HT SoftChickpeaRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChickpeaRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addADIBlooms(on: root)
        addADIStems(on: root)
        addADILeaves(on: root)
        addADIBees(on: root)
        addADIDew(on: root)
        addADIGrass(on: root)
        addADIButterfly(on: root)
        addADIStone(on: root)
        addADISoil(on: root)
        addADICloth(on: root)
        addADIBase(on: root)
        addADIShadow(on: root)
        polishSoftChickpeaRowMossCrestMaterials(on: root)
    }

    private static func addADIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htADIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softChickpeaRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADIStems(on root: SCNNode) {
        if root.childNode(withName: "htADIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softChickpeaRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADILeaves(on root: SCNNode) {
        if root.childNode(withName: "htADILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softChickpeaRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addADIBees(on root: SCNNode) {
        if root.childNode(withName: "htADIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softChickpeaRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADIDew(on root: SCNNode) {
        if root.childNode(withName: "htADIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softChickpeaRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addADIGrass(on root: SCNNode) {
        if root.childNode(withName: "htADIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softChickpeaRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addADIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htADIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softChickpeaRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADIStone(on root: SCNNode) {
        if root.childNode(withName: "htADIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softChickpeaRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADISoil(on root: SCNNode) {
        if root.childNode(withName: "htADISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChickpeaRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADICloth(on root: SCNNode) {
        if root.childNode(withName: "htADICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChickpeaRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADIBase(on root: SCNNode) {
        if root.childNode(withName: "htADIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChickpeaRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADIShadow(on root: SCNNode) {
        if root.childNode(withName: "htADIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChickpeaRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChickpeaRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
