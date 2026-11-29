import SceneKit
import UIKit

/// Soft HT SoftRimrockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimrockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWyeBlooms(on: root)
        addWyeStems(on: root)
        addWyeLeaves(on: root)
        addWyeBees(on: root)
        addWyeDew(on: root)
        addWyeGrass(on: root)
        addWyeButterfly(on: root)
        addWyeStone(on: root)
        addWyeSoil(on: root)
        addWyeCloth(on: root)
        addWyeBase(on: root)
        addWyeShadow(on: root)
        polishSoftRimrockMossCrestMaterials(on: root)
    }

    private static func addWyeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWyeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyeBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimrockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWyeStems(on root: SCNNode) {
        if root.childNode(withName: "htWyeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyeStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimrockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWyeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWyeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyeLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimrockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWyeBees(on root: SCNNode) {
        if root.childNode(withName: "htWyeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyeBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimrockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWyeDew(on root: SCNNode) {
        if root.childNode(withName: "htWyeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyeDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimrockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWyeGrass(on root: SCNNode) {
        if root.childNode(withName: "htWyeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyeGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimrockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWyeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWyeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyeButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimrockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWyeStone(on root: SCNNode) {
        if root.childNode(withName: "htWyeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyeStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimrockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWyeSoil(on root: SCNNode) {
        if root.childNode(withName: "htWyeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyeSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRimrockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWyeCloth(on root: SCNNode) {
        if root.childNode(withName: "htWyeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyeCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRimrockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWyeBase(on root: SCNNode) {
        if root.childNode(withName: "htWyeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyeBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRimrockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWyeShadow(on root: SCNNode) {
        if root.childNode(withName: "htWyeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyeShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRimrockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimrockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
