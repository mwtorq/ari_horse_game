import SceneKit
import UIKit

/// Soft HT SoftShortEaredMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShortEaredMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBKNBlooms(on: root)
        addBKNStems(on: root)
        addBKNLeaves(on: root)
        addBKNBees(on: root)
        addBKNDew(on: root)
        addBKNGrass(on: root)
        addBKNButterfly(on: root)
        addBKNStone(on: root)
        addBKNSoil(on: root)
        addBKNCloth(on: root)
        addBKNBase(on: root)
        addBKNShadow(on: root)
        polishSoftShortEaredMossCrestMaterials(on: root)
    }

    private static func addBKNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBKNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKNBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softShortEaredMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKNStems(on root: SCNNode) {
        if root.childNode(withName: "htBKNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKNStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softShortEaredMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBKNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKNLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softShortEaredMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBKNBees(on root: SCNNode) {
        if root.childNode(withName: "htBKNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKNBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softShortEaredMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKNDew(on root: SCNNode) {
        if root.childNode(withName: "htBKNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKNDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softShortEaredMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBKNGrass(on root: SCNNode) {
        if root.childNode(withName: "htBKNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKNGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softShortEaredMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBKNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBKNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKNButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softShortEaredMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKNStone(on root: SCNNode) {
        if root.childNode(withName: "htBKNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKNStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softShortEaredMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKNSoil(on root: SCNNode) {
        if root.childNode(withName: "htBKNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKNSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShortEaredMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKNCloth(on root: SCNNode) {
        if root.childNode(withName: "htBKNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKNCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShortEaredMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKNBase(on root: SCNNode) {
        if root.childNode(withName: "htBKNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKNBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShortEaredMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKNShadow(on root: SCNNode) {
        if root.childNode(withName: "htBKNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKNShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShortEaredMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShortEaredMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
