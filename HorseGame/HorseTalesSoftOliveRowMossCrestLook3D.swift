import SceneKit
import UIKit

/// Soft HT SoftOliveRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOliveRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAMIBlooms(on: root)
        addAMIStems(on: root)
        addAMILeaves(on: root)
        addAMIBees(on: root)
        addAMIDew(on: root)
        addAMIGrass(on: root)
        addAMIButterfly(on: root)
        addAMIStone(on: root)
        addAMISoil(on: root)
        addAMICloth(on: root)
        addAMIBase(on: root)
        addAMIShadow(on: root)
        polishSoftOliveRowMossCrestMaterials(on: root)
    }

    private static func addAMIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAMIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMIBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softOliveRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMIStems(on root: SCNNode) {
        if root.childNode(withName: "htAMIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMIStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softOliveRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMILeaves(on root: SCNNode) {
        if root.childNode(withName: "htAMILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMILeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softOliveRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAMIBees(on root: SCNNode) {
        if root.childNode(withName: "htAMIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMIBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softOliveRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMIDew(on root: SCNNode) {
        if root.childNode(withName: "htAMIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMIDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softOliveRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAMIGrass(on root: SCNNode) {
        if root.childNode(withName: "htAMIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMIGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softOliveRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAMIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAMIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMIButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softOliveRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMIStone(on root: SCNNode) {
        if root.childNode(withName: "htAMIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMIStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softOliveRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMISoil(on root: SCNNode) {
        if root.childNode(withName: "htAMISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMISoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOliveRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMICloth(on root: SCNNode) {
        if root.childNode(withName: "htAMICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMICloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOliveRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMIBase(on root: SCNNode) {
        if root.childNode(withName: "htAMIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMIBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOliveRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMIShadow(on root: SCNNode) {
        if root.childNode(withName: "htAMIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMIShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOliveRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOliveRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
