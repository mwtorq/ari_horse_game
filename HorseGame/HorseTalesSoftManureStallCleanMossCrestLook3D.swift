import SceneKit
import UIKit

/// Soft HT SoftManureStallCleanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureStallCleanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGYOBlooms(on: root)
        addGYOStems(on: root)
        addGYOLeaves(on: root)
        addGYOBees(on: root)
        addGYODew(on: root)
        addGYOGrass(on: root)
        addGYOButterfly(on: root)
        addGYOStone(on: root)
        addGYOSoil(on: root)
        addGYOCloth(on: root)
        addGYOBase(on: root)
        addGYOShadow(on: root)
        polishSoftManureStallCleanMossCrestMaterials(on: root)
    }

    private static func addGYOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGYOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureStallCleanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYOStems(on root: SCNNode) {
        if root.childNode(withName: "htGYOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureStallCleanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGYOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureStallCleanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGYOBees(on root: SCNNode) {
        if root.childNode(withName: "htGYOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureStallCleanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYODew(on root: SCNNode) {
        if root.childNode(withName: "htGYODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureStallCleanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGYOGrass(on root: SCNNode) {
        if root.childNode(withName: "htGYOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureStallCleanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGYOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGYOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureStallCleanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYOStone(on root: SCNNode) {
        if root.childNode(withName: "htGYOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureStallCleanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYOSoil(on root: SCNNode) {
        if root.childNode(withName: "htGYOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softManureStallCleanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYOCloth(on root: SCNNode) {
        if root.childNode(withName: "htGYOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softManureStallCleanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYOBase(on root: SCNNode) {
        if root.childNode(withName: "htGYOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softManureStallCleanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYOShadow(on root: SCNNode) {
        if root.childNode(withName: "htGYOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softManureStallCleanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureStallCleanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
