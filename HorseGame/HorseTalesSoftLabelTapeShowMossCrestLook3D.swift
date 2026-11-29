import SceneKit
import UIKit

/// Soft HT SoftLabelTapeShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLabelTapeShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGBIBlooms(on: root)
        addGBIStems(on: root)
        addGBILeaves(on: root)
        addGBIBees(on: root)
        addGBIDew(on: root)
        addGBIGrass(on: root)
        addGBIButterfly(on: root)
        addGBIStone(on: root)
        addGBISoil(on: root)
        addGBICloth(on: root)
        addGBIBase(on: root)
        addGBIShadow(on: root)
        polishSoftLabelTapeShowMossCrestMaterials(on: root)
    }

    private static func addGBIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGBIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLabelTapeShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBIStems(on root: SCNNode) {
        if root.childNode(withName: "htGBIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLabelTapeShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBILeaves(on root: SCNNode) {
        if root.childNode(withName: "htGBILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLabelTapeShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGBIBees(on root: SCNNode) {
        if root.childNode(withName: "htGBIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLabelTapeShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBIDew(on root: SCNNode) {
        if root.childNode(withName: "htGBIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLabelTapeShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGBIGrass(on root: SCNNode) {
        if root.childNode(withName: "htGBIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLabelTapeShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGBIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGBIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLabelTapeShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBIStone(on root: SCNNode) {
        if root.childNode(withName: "htGBIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLabelTapeShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBISoil(on root: SCNNode) {
        if root.childNode(withName: "htGBISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLabelTapeShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBICloth(on root: SCNNode) {
        if root.childNode(withName: "htGBICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLabelTapeShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBIBase(on root: SCNNode) {
        if root.childNode(withName: "htGBIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLabelTapeShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBIShadow(on root: SCNNode) {
        if root.childNode(withName: "htGBIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLabelTapeShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLabelTapeShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
