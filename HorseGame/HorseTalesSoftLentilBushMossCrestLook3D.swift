import SceneKit
import UIKit

/// Soft HT SoftLentilBushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLentilBushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addACBBlooms(on: root)
        addACBStems(on: root)
        addACBLeaves(on: root)
        addACBBees(on: root)
        addACBDew(on: root)
        addACBGrass(on: root)
        addACBButterfly(on: root)
        addACBStone(on: root)
        addACBSoil(on: root)
        addACBCloth(on: root)
        addACBBase(on: root)
        addACBShadow(on: root)
        polishSoftLentilBushMossCrestMaterials(on: root)
    }

    private static func addACBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htACBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACBBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLentilBushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACBStems(on root: SCNNode) {
        if root.childNode(withName: "htACBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACBStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLentilBushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htACBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACBLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLentilBushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addACBBees(on root: SCNNode) {
        if root.childNode(withName: "htACBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACBBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLentilBushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACBDew(on root: SCNNode) {
        if root.childNode(withName: "htACBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACBDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLentilBushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addACBGrass(on root: SCNNode) {
        if root.childNode(withName: "htACBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACBGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLentilBushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addACBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htACBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACBButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLentilBushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACBStone(on root: SCNNode) {
        if root.childNode(withName: "htACBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACBStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLentilBushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACBSoil(on root: SCNNode) {
        if root.childNode(withName: "htACBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACBSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLentilBushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACBCloth(on root: SCNNode) {
        if root.childNode(withName: "htACBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACBCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLentilBushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACBBase(on root: SCNNode) {
        if root.childNode(withName: "htACBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACBBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLentilBushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACBShadow(on root: SCNNode) {
        if root.childNode(withName: "htACBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACBShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLentilBushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLentilBushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
