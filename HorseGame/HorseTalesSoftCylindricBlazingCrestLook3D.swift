import SceneKit
import UIKit

/// Soft HT SoftCylindricBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCylindricBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCbcBlooms(on: root)
        addCbcStems(on: root)
        addCbcLeaves(on: root)
        addCbcBees(on: root)
        addCbcDew(on: root)
        addCbcGrass(on: root)
        addCbcButterfly(on: root)
        addCbcStone(on: root)
        addCbcSoil(on: root)
        addCbcCloth(on: root)
        addCbcBase(on: root)
        addCbcShadow(on: root)
        polishSoftCylindricBlazingCrestMaterials(on: root)
    }

    private static func addCbcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCbcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbcBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCylindricBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbcStems(on root: SCNNode) {
        if root.childNode(withName: "htCbcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbcStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCylindricBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCbcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCbcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbcLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCylindricBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCbcBees(on root: SCNNode) {
        if root.childNode(withName: "htCbcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbcBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCylindricBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbcDew(on root: SCNNode) {
        if root.childNode(withName: "htCbcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbcDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCylindricBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCbcGrass(on root: SCNNode) {
        if root.childNode(withName: "htCbcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbcGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCylindricBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCbcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCbcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbcButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCylindricBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbcStone(on root: SCNNode) {
        if root.childNode(withName: "htCbcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbcStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCylindricBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCbcSoil(on root: SCNNode) {
        if root.childNode(withName: "htCbcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbcSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCylindricBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbcCloth(on root: SCNNode) {
        if root.childNode(withName: "htCbcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbcCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCylindricBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbcBase(on root: SCNNode) {
        if root.childNode(withName: "htCbcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbcBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCylindricBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbcShadow(on root: SCNNode) {
        if root.childNode(withName: "htCbcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbcShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCylindricBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCylindricBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
