import SceneKit
import UIKit

/// Soft HT SoftSwallowtailCatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSwallowtailCatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPvmBlooms(on: root)
        addPvmStems(on: root)
        addPvmLeaves(on: root)
        addPvmBees(on: root)
        addPvmDew(on: root)
        addPvmGrass(on: root)
        addPvmButterfly(on: root)
        addPvmStone(on: root)
        addPvmSoil(on: root)
        addPvmCloth(on: root)
        addPvmBase(on: root)
        addPvmShadow(on: root)
        polishSoftSwallowtailCatMossCrestMaterials(on: root)
    }

    private static func addPvmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPvmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPvmBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSwallowtailCatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPvmStems(on root: SCNNode) {
        if root.childNode(withName: "htPvmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPvmStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSwallowtailCatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPvmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPvmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPvmLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSwallowtailCatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPvmBees(on root: SCNNode) {
        if root.childNode(withName: "htPvmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPvmBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSwallowtailCatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPvmDew(on root: SCNNode) {
        if root.childNode(withName: "htPvmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPvmDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSwallowtailCatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPvmGrass(on root: SCNNode) {
        if root.childNode(withName: "htPvmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPvmGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSwallowtailCatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPvmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPvmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPvmButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSwallowtailCatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPvmStone(on root: SCNNode) {
        if root.childNode(withName: "htPvmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPvmStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSwallowtailCatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPvmSoil(on root: SCNNode) {
        if root.childNode(withName: "htPvmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPvmSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSwallowtailCatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPvmCloth(on root: SCNNode) {
        if root.childNode(withName: "htPvmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPvmCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSwallowtailCatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPvmBase(on root: SCNNode) {
        if root.childNode(withName: "htPvmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPvmBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSwallowtailCatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPvmShadow(on root: SCNNode) {
        if root.childNode(withName: "htPvmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPvmShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSwallowtailCatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSwallowtailCatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
