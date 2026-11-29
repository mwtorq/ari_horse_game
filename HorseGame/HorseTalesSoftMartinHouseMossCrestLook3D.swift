import SceneKit
import UIKit

/// Soft HT SoftMartinHouseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartinHouseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBKVBlooms(on: root)
        addBKVStems(on: root)
        addBKVLeaves(on: root)
        addBKVBees(on: root)
        addBKVDew(on: root)
        addBKVGrass(on: root)
        addBKVButterfly(on: root)
        addBKVStone(on: root)
        addBKVSoil(on: root)
        addBKVCloth(on: root)
        addBKVBase(on: root)
        addBKVShadow(on: root)
        polishSoftMartinHouseMossCrestMaterials(on: root)
    }

    private static func addBKVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBKVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKVBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartinHouseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKVStems(on root: SCNNode) {
        if root.childNode(withName: "htBKVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKVStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartinHouseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBKVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKVLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartinHouseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBKVBees(on root: SCNNode) {
        if root.childNode(withName: "htBKVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKVBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartinHouseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKVDew(on root: SCNNode) {
        if root.childNode(withName: "htBKVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKVDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartinHouseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBKVGrass(on root: SCNNode) {
        if root.childNode(withName: "htBKVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKVGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartinHouseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBKVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBKVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKVButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartinHouseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKVStone(on root: SCNNode) {
        if root.childNode(withName: "htBKVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKVStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartinHouseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKVSoil(on root: SCNNode) {
        if root.childNode(withName: "htBKVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKVSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMartinHouseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKVCloth(on root: SCNNode) {
        if root.childNode(withName: "htBKVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKVCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMartinHouseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKVBase(on root: SCNNode) {
        if root.childNode(withName: "htBKVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKVBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMartinHouseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKVShadow(on root: SCNNode) {
        if root.childNode(withName: "htBKVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKVShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMartinHouseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartinHouseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
