import SceneKit
import UIKit

/// Soft HT SoftPastureShelterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastureShelterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGZOBlooms(on: root)
        addGZOStems(on: root)
        addGZOLeaves(on: root)
        addGZOBees(on: root)
        addGZODew(on: root)
        addGZOGrass(on: root)
        addGZOButterfly(on: root)
        addGZOStone(on: root)
        addGZOSoil(on: root)
        addGZOCloth(on: root)
        addGZOBase(on: root)
        addGZOShadow(on: root)
        polishSoftPastureShelterMossCrestMaterials(on: root)
    }

    private static func addGZOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGZOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastureShelterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZOStems(on root: SCNNode) {
        if root.childNode(withName: "htGZOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastureShelterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGZOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastureShelterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGZOBees(on root: SCNNode) {
        if root.childNode(withName: "htGZOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastureShelterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZODew(on root: SCNNode) {
        if root.childNode(withName: "htGZODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastureShelterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGZOGrass(on root: SCNNode) {
        if root.childNode(withName: "htGZOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastureShelterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGZOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGZOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastureShelterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZOStone(on root: SCNNode) {
        if root.childNode(withName: "htGZOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastureShelterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZOSoil(on root: SCNNode) {
        if root.childNode(withName: "htGZOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPastureShelterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZOCloth(on root: SCNNode) {
        if root.childNode(withName: "htGZOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPastureShelterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZOBase(on root: SCNNode) {
        if root.childNode(withName: "htGZOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPastureShelterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZOShadow(on root: SCNNode) {
        if root.childNode(withName: "htGZOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPastureShelterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastureShelterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
