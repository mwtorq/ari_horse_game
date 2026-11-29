import SceneKit
import UIKit

/// Soft HT SoftUplandBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUplandBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUblBlooms(on: root)
        addUblStems(on: root)
        addUblLeaves(on: root)
        addUblBees(on: root)
        addUblDew(on: root)
        addUblGrass(on: root)
        addUblButterfly(on: root)
        addUblStone(on: root)
        addUblSoil(on: root)
        addUblCloth(on: root)
        addUblBase(on: root)
        addUblShadow(on: root)
        polishSoftUplandBlazingCrestMaterials(on: root)
    }

    private static func addUblBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUblBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUblBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softUplandBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUblStems(on root: SCNNode) {
        if root.childNode(withName: "htUblStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUblStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softUplandBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUblLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUblLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUblLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softUplandBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUblBees(on root: SCNNode) {
        if root.childNode(withName: "htUblBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUblBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softUplandBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUblDew(on root: SCNNode) {
        if root.childNode(withName: "htUblDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUblDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softUplandBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUblGrass(on root: SCNNode) {
        if root.childNode(withName: "htUblGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUblGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softUplandBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUblButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUblButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUblButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softUplandBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUblStone(on root: SCNNode) {
        if root.childNode(withName: "htUblStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUblStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softUplandBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUblSoil(on root: SCNNode) {
        if root.childNode(withName: "htUblSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUblSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softUplandBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUblCloth(on root: SCNNode) {
        if root.childNode(withName: "htUblCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUblCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softUplandBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUblBase(on root: SCNNode) {
        if root.childNode(withName: "htUblBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUblBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softUplandBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUblShadow(on root: SCNNode) {
        if root.childNode(withName: "htUblShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUblShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softUplandBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUplandBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
