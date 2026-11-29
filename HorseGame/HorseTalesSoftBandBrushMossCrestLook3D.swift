import SceneKit
import UIKit

/// Soft HT SoftBandBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKMIBlooms(on: root)
        addKMIStems(on: root)
        addKMILeaves(on: root)
        addKMIBees(on: root)
        addKMIDew(on: root)
        addKMIGrass(on: root)
        addKMIButterfly(on: root)
        addKMIStone(on: root)
        addKMISoil(on: root)
        addKMICloth(on: root)
        addKMIBase(on: root)
        addKMIShadow(on: root)
        polishSoftBandBrushMossCrestMaterials(on: root)
    }

    private static func addKMIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKMIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMIStems(on root: SCNNode) {
        if root.childNode(withName: "htKMIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMILeaves(on root: SCNNode) {
        if root.childNode(withName: "htKMILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKMIBees(on root: SCNNode) {
        if root.childNode(withName: "htKMIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMIDew(on root: SCNNode) {
        if root.childNode(withName: "htKMIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKMIGrass(on root: SCNNode) {
        if root.childNode(withName: "htKMIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKMIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKMIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMIStone(on root: SCNNode) {
        if root.childNode(withName: "htKMIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMISoil(on root: SCNNode) {
        if root.childNode(withName: "htKMISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBandBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMICloth(on root: SCNNode) {
        if root.childNode(withName: "htKMICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBandBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMIBase(on root: SCNNode) {
        if root.childNode(withName: "htKMIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBandBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMIShadow(on root: SCNNode) {
        if root.childNode(withName: "htKMIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBandBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
